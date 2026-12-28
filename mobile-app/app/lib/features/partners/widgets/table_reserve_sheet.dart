import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/models.dart';
import '../../../core/table/table_draft.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/buttons.dart' show PrimaryButton;
import '../../../shared/widgets/island_sheet.dart' show IslandBackButton, showIslandSheet;
import '../../../shared/widgets/opening_hours.dart' show OpeningHours, partnerOpeningHoursProvider;
import '../../../shared/widgets/sized_network_image.dart';
import '../../../shared/widgets/snappy_tap.dart';
import '../../../shared/widgets/step_slide.dart';
import '../../../shared/widgets/time_wheels.dart';
import 'reserve_pieces.dart' show ReserveCalendar;

const _wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const _mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];

/// «Sex 9 jan» (DESIGN.md §0: sem vírgula).
String tableDay(DateTime d) {
  final n = DateTime.now();
  final diff = DateTime(d.year, d.month, d.day).difference(DateTime(n.year, n.month, n.day)).inDays;
  if (diff == 0) return 'Hoje';
  if (diff == 1) return 'Amanhã';
  return '${_wd[d.weekday - 1]} ${d.day} ${_mo[d.month - 1]}';
}

const _ink = AppTheme.ink;
const _muted = AppTheme.inkMuted;
const _caps = TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: _muted);

/// 18 «Reservar mesa»: o dia e a hora, quantas pessoas e quem paga, e o
/// evento (um novo «Jantar na …» ou um que já tenho, 21). Devolve o
/// rascunho; a mesa só se reserva no fim (20).
Future<TableDraft?> showTableReserveSheet(
  BuildContext context, {
  required String partnerId,
  required String partnerName,
  String? partnerImage,
  String? partnerCity,
  List<Event> events = const [],
  TableDraft? initial,
}) =>
    showIslandSheet<TableDraft>(
      context: context,
      isScrollControlled: true,
      confirmExit: true,
      builder: (_) => _TableReserveSheet(
        partnerId: partnerId,
        partnerName: partnerName,
        partnerImage: partnerImage,
        partnerCity: partnerCity,
        events: events,
        initial: initial,
      ),
    );

enum _S { main, day, hour, join }

class _TableReserveSheet extends ConsumerStatefulWidget {
  final String partnerId;
  final String partnerName;
  final String? partnerImage;
  final String? partnerCity;
  final List<Event> events;
  final TableDraft? initial;
  const _TableReserveSheet({
    required this.partnerId,
    required this.partnerName,
    this.partnerImage,
    this.partnerCity,
    required this.events,
    this.initial,
  });

  @override
  ConsumerState<_TableReserveSheet> createState() => _TableReserveSheetState();
}

class _TableReserveSheetState extends ConsumerState<_TableReserveSheet> {
  _S _step = _S.main;
  late DateTime _date;
  late String _time;
  late int _people;
  late bool _each;
  Event? _event;
  Event? _joinPick;
  DateTime? _dayPick;
  late DateTime _month;
  String? _wheel;
  String? _error;
  bool _busy = false;

  OpeningHours? get _hours => ref.read(partnerOpeningHoursProvider(widget.partnerId)).value;

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    final now = DateTime.now();
    _date = i?.date ?? DateTime(now.year, now.month, now.day + 1);
    _time = i?.time ?? '20:00';
    _people = i?.people ?? 2;
    _each = i?.eachPays ?? false;
    _event = i?.event;
    _month = DateTime(_date.year, _date.month);
  }

  bool _closedOn(DateTime d) {
    final h = _hours;
    final today = DateTime.now();
    if (DateTime(d.year, d.month, d.day).isBefore(DateTime(today.year, today.month, today.day))) return true;
    return h != null && !h.isEmpty && !h.days.containsKey(d.weekday);
  }

  static int _mins(String hhmm) {
    final p = hhmm.split(':');
    return (int.tryParse(p.first) ?? 0) * 60 + (p.length > 1 ? int.tryParse(p[1]) ?? 0 : 0);
  }

  static bool _isToday(DateTime d) {
    final n = DateTime.now();
    return d.year == n.year && d.month == n.month && d.day == n.day;
  }

  static String _hhmm(int m) => '${((m ~/ 60) % 24).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';

  /// As horas em que está aberto nesse dia, de 15 em 15 minutos (até 1 h
  /// antes de fechar). Sem horário, 12:00 às 23:00.
  List<String> _slots(DateTime d) {
    final day = _hours?.days[d.weekday];
    var from = 12 * 60;
    var to = 23 * 60;
    if (day != null) {
      from = _mins(day.$1);
      to = _mins(day.$2);
      if (to <= from) to += 24 * 60;
      to -= 60;
    }
    final now = DateTime.now();
    final isToday = d.year == now.year && d.month == now.month && d.day == now.day;
    final nowMin = now.hour * 60 + now.minute + 30;
    return [
      for (var m = from + (15 - from % 15) % 15; m <= to; m += 15)
        if (!isToday || m >= nowMin) _hhmm(m),
    ];
  }

  void _go(_S s) => setState(() {
        _error = null;
        _step = s;
        if (s == _S.day) {
          _dayPick = _date;
          _month = DateTime(_date.year, _date.month);
        }
        if (s == _S.hour) _wheel = _time;
        if (s == _S.join) _joinPick = _event;
      });

  Future<void> _continue() async {
    if (_busy) return;
    final slots = _slots(_date);
    if (_closedOn(_date) || slots.isEmpty) {
      setState(() => _error = '${widget.partnerName} está fechado nesse dia. Escolhe outro.');
      return;
    }
    if (!slots.contains(_time)) {
      setState(() => _error = 'A essa hora, ${widget.partnerName} está fechado. Escolhe outra.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final s = await tableSlotStatus(widget.partnerId, _date, _time, _people);
    if (!mounted) return;
    if (s.status == 'no_room') {
      setState(() {
        _busy = false;
        _error = 'Já não há lugar às $_time. Escolhe outra hora.';
      });
      return;
    }
    final d = widget.initial ??
        TableDraft(
          partnerId: widget.partnerId,
          partnerName: widget.partnerName,
          partnerImage: widget.partnerImage,
          date: _date,
          time: _time,
          people: _people,
          eachPays: _each,
        );
    d
      ..date = _date
      ..time = _time
      ..people = _people
      ..eachPays = _each
      ..event = _event
      ..slot = s.status
      ..groupThreshold = s.threshold
      ..groupMenusOnly = s.groupMenusOnly
      ..touch();
    Navigator.of(context).pop(d);
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(partnerOpeningHoursProvider(widget.partnerId));
    final order = _step.index;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 26, 20, 16),
        child: StepSlide(
          id: _step,
          order: order,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: switch (_step) {
              _S.main => _main(),
              _S.day => _day(),
              _S.hour => _hour(),
              _S.join => _join(),
            },
          ),
        ),
      ),
    );
  }

  Widget _header(String title, String sub, {bool back = false}) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (back) ...[
          IslandBackButton(onTap: () => _go(_S.main)),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _ink)),
            const SizedBox(height: 4),
            Text(sub, style: const TextStyle(fontSize: 13, color: _muted)),
          ]),
        ),
      ]);

  Widget _line(String name, String value, VoidCallback onTap, {bool top = true}) => Semantics(
        button: true,
        label: '$name, $value',
        child: SnappyTap(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            decoration: BoxDecoration(
              border: Border(
                top: top ? const BorderSide(color: AppTheme.line) : BorderSide.none,
                bottom: const BorderSide(color: AppTheme.line),
              ),
            ),
            child: Row(children: [
              Expanded(child: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _ink))),
              Text(value, style: const TextStyle(fontSize: 14, color: _muted)),
              const SizedBox(width: 8),
              const Icon(Hi.chevronRight, size: 18, color: _muted),
            ]),
          ),
        ),
      );

  Widget _round(IconData icon, String label, VoidCallback? onTap) => Semantics(
        button: true,
        label: label,
        child: SnappyTap(
          onTap: onTap,
          child: Opacity(
            opacity: onTap == null ? 0.35 : 1,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(color: AppTheme.inset, shape: BoxShape.circle),
              child: Icon(icon, size: 20, color: _ink),
            ),
          ),
        ),
      );

  Widget _pill(String label, bool on, VoidCallback onTap) => Expanded(
        child: Semantics(
          button: true,
          selected: on,
          child: SnappyTap(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: on ? AppTheme.action : AppTheme.inset, borderRadius: BorderRadius.circular(6)),
              child: Text(label,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: on ? Colors.white : _ink)),
            ),
          ),
        ),
      );

  Widget _errorLine() => _error == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Text(_error!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF9A3B27))),
        );

  List<Widget> _main() {
    final ev = _event;
    return [
      _header('Reservar mesa', [widget.partnerName, if ((widget.partnerCity ?? '').isNotEmpty) widget.partnerCity!].join(', ')),
      const SizedBox(height: 16),
      _line('Dia', tableDay(_date), () => _go(_S.day)),
      _line('Hora', _time, () => _go(_S.hour), top: false),
      const SizedBox(height: 24),
      const Text('QUANTAS PESSOAS?', style: _caps),
      const SizedBox(height: 12),
      Row(children: [
        _round(Hi.minus, 'Menos', _people > 1 ? () => setState(() => _people--) : null),
        SizedBox(
          width: 56,
          child: Text('$_people',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.w700, color: _ink, fontFeatures: [FontFeature.tabularFigures()])),
        ),
        _round(Hi.plus, 'Mais', _people < 200 ? () => setState(() => _people++) : null),
        const SizedBox(width: 16),
        const Expanded(child: Text('Contigo. Mais ou menos.', style: TextStyle(fontSize: 13, color: _muted))),
      ]),
      const SizedBox(height: 24),
      const Text('QUEM PAGA?', style: _caps),
      const SizedBox(height: 12),
      Row(children: [
        _pill('Pago eu', !_each, () => setState(() => _each = false)),
        const SizedBox(width: 8),
        _pill('Cada um o seu', _each, () => setState(() => _each = true)),
      ]),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F6F2),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFE2EDE5)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(ev == null ? 'Criamos o evento «Jantar na ${widget.partnerName}»' : 'A mesa fica no evento «${ev.displayNames}»',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _ink)),
          const SizedBox(height: 2),
          Text(ev == null ? 'Para convidares quem vem. O nome muda-se depois.' : 'Com os convidados que já tens.',
              style: const TextStyle(fontSize: 13, color: _muted)),
        ]),
      ),
      if (widget.events.isNotEmpty) ...[
        const SizedBox(height: 12),
        Semantics(
          button: true,
          child: SnappyTap(
            onTap: () => _go(_S.join),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(ev == null ? 'Juntar a um evento que já tenho ›' : 'Mudar de evento ›',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.action)),
            ),
          ),
        ),
      ],
      _errorLine(),
      const SizedBox(height: 16),
      PrimaryButton(label: 'Continuar', loading: _busy, onPressed: _continue),
    ];
  }

  List<Widget> _day() {
    final now = DateTime.now();
    final pick = _dayPick;
    return [
      _header('Que dia?', widget.partnerName, back: true),
      const SizedBox(height: 16),
      ReserveCalendar(
        month: _month,
        firstMonth: DateTime(now.year, now.month),
        selected: pick,
        blocked: (d) => _closedOn(d) || _slots(d).isEmpty,
        onPick: (d) => setState(() => _dayPick = d),
        onMonth: (m) => setState(() => _month = m),
      ),
      const SizedBox(height: 8),
      const Text('Os dias riscados são os dias em que está fechado.', style: TextStyle(fontSize: 13, color: _muted)),
      const SizedBox(height: 16),
      PrimaryButton(
        label: pick == null ? 'Escolhe um dia' : 'Escolher ${tableDay(pick)}',
        onPressed: pick == null
            ? null
            : () => setState(() {
                  _date = pick;
                  final s = _slots(pick);
                  if (s.isNotEmpty && !s.contains(_time)) _time = s.contains('20:00') ? '20:00' : s[s.length ~/ 2];
                  _step = _S.main;
                }),
      ),
    ];
  }

  List<Widget> _hour() {
    final slots = _slots(_date);
    final hours = <String>[for (final s in slots) s.split(':').first].toSet().toList();
    final cur = _wheel ?? _time;
    var h = cur.split(':').first;
    var m = cur.split(':').last;
    if (!hours.contains(h) && hours.isNotEmpty) h = hours[hours.length ~/ 2];
    final mins = [for (final s in slots) if (s.startsWith('$h:')) s.split(':').last];
    if (!mins.contains(m) && mins.isNotEmpty) m = mins.first;
    final day = _hours?.days[_date.weekday];
    return [
      _header('A que horas?', [widget.partnerName, tableDay(_date)].join(', '), back: true),
      const SizedBox(height: 16),
      if (slots.isEmpty)
        const Text('Nesse dia está fechado. Escolhe outro dia.', style: TextStyle(fontSize: 14, color: _ink))
      else
        TimeWheels(
          key: ValueKey('hora-$_date'),
          columns: [
            WheelColumn(label: 'HORA', options: hours, value: h, onChanged: (v) => setState(() => _wheel = '$v:$m')),
            WheelColumn(label: 'MINUTOS', options: mins, value: m, onChanged: (v) => setState(() => _wheel = '$h:$v')),
          ],
        ),
      if (_isToday(_date) && slots.isNotEmpty) ...[
        const SizedBox(height: 8),
        Text('Reserva-se até 30 min antes: hoje, a partir das ${slots.first}. Só aparecem as horas em que está aberto.',
            style: const TextStyle(fontSize: 13, color: _muted)),
      ] else if (day != null) ...[
        const SizedBox(height: 8),
        Text('Abre das ${day.$1} às ${day.$2}. A roda só mostra as horas em que está aberto.',
            style: const TextStyle(fontSize: 13, color: _muted)),
      ],
      const SizedBox(height: 16),
      PrimaryButton(
        label: slots.isEmpty ? 'Escolhe outro dia' : 'Escolher $h:$m',
        onPressed: slots.isEmpty
            ? null
            : () => setState(() {
                  _time = '$h:$m';
                  _step = _S.main;
                }),
      ),
    ];
  }

  /// 21 «Juntar a um evento»: os eventos que organizo e ainda vêm aí.
  List<Widget> _join() {
    final pick = _joinPick;
    return [
      _header('Juntar a um evento', 'A mesa fica nesse evento, com os convidados que já tens.', back: true),
      const SizedBox(height: 12),
      for (final (i, e) in widget.events.indexed)
        Semantics(
          button: true,
          selected: pick?.id == e.id,
          child: SnappyTap(
            onTap: () => setState(() => _joinPick = e),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(border: i == 0 ? null : const Border(top: BorderSide(color: AppTheme.line))),
              child: Row(children: [
                Container(
                  width: 52,
                  height: 52,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                      color: AppTheme.inset, borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
                  child: e.coverPhotoUrl == null ? null : SizedNetworkImage(e.coverPhotoUrl!, fit: BoxFit.cover),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(e.displayNames,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _ink)),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if (e.eventDate != null) tableDay(e.eventDate!),
                        if ((e.estimatedGuests ?? 0) > 0) '${e.estimatedGuests} pessoas',
                      ].join(', '),
                      style: const TextStyle(fontSize: 13, color: _muted),
                    ),
                  ]),
                ),
                const SizedBox(width: 12),
                _Check(on: pick?.id == e.id),
              ]),
            ),
          ),
        ),
      const Divider(height: 1, thickness: 1, color: AppTheme.line),
      const SizedBox(height: 12),
      const Text('Só aparecem os eventos que organizas e que ainda vêm aí.', style: TextStyle(fontSize: 13, color: _muted)),
      const SizedBox(height: 16),
      PrimaryButton(
        label: pick == null ? 'Escolhe um evento' : 'Juntar ao ${pick.displayNames}',
        onPressed: pick == null
            ? null
            : () => setState(() {
                  _event = pick;
                  if (pick.eventDate != null && !_closedOn(pick.eventDate!)) _date = pick.eventDate!;
                  if ((pick.estimatedGuests ?? 0) > 0) _people = pick.estimatedGuests!;
                  _step = _S.main;
                }),
      ),
      const SizedBox(height: 8),
      Center(
        child: Semantics(
          button: true,
          child: SnappyTap(
            onTap: () => setState(() {
              _event = null;
              _step = _S.main;
            }),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Text('Criar um evento novo', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFFA19D98))),
            ),
          ),
        ),
      ),
    ];
  }
}

class _Check extends StatelessWidget {
  final bool on;
  const _Check({required this.on});
  @override
  Widget build(BuildContext context) => AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: on ? AppTheme.action : Colors.white,
          shape: BoxShape.circle,
          border: on ? null : Border.all(color: const Color(0xFFCFCFCF), width: 1.5),
        ),
        child: on ? const Icon(Hi.check, size: 14, color: Colors.white) : null,
      );
}
