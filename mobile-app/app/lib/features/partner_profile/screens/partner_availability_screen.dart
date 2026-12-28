import '../../../shared/widgets/time_wheels.dart';
import '../../../shared/widgets/opening_hours.dart';
import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/partner_profile/partner_profile_controller.dart';
import '../../../core/partner_app/partner_app_providers.dart' show partnerGroupThresholdProvider, saveGroupThreshold, partnerSeatingProvider, savePartnerSeating, PartnerSeating;
import '../menus/menu_kit.dart' show RoundStepper;
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/auth_ui.dart';
import '../../../shared/widgets/page_header.dart';

/// "Disponibilidade" do parceiro — saiu de Informações do negócio para
/// ter a sua própria linha no Perfil (pedido 2026-10-17).
class PartnerAvailabilityScreen extends ConsumerStatefulWidget {
  const PartnerAvailabilityScreen({super.key});

  @override
  ConsumerState<PartnerAvailabilityScreen> createState() => _PartnerAvailabilityScreenState();
}

class _PartnerAvailabilityScreenState extends ConsumerState<PartnerAvailabilityScreen> {
  late final _initial = ref.read(authControllerProvider).profile!;
  late bool _accepting = _initial.acceptingRequests;
  late bool _travels = _initial.travelsForEvents;
  late final _distance = TextEditingController(text: _initial.maxTravelDistanceKm?.toString() ?? '');
  bool _saving = false;

  /// Horário de funcionamento (241), na Disponibilidade (pedido 2026-11-25).
  OpeningHours? _hours;

  /// «Aceitas tu a partir de» (269, mockup P4): a partir de quantas pessoas
  /// uma reserva é um grupo (menus e preço de grupo). 9 por omissão.
  int? _group;
  int? _groupLoaded;

  /// Lugares, pessoas por hora e tempo de mesa (274).
  PartnerSeating? _seat;
  PartnerSeating? _seatLoaded;

  @override
  void initState() {
    super.initState();
    ref.read(partnerOpeningHoursProvider(_initial.id).future).then((h) {
      if (mounted && _hours == null) setState(() => _hours = h ?? OpeningHours.standard);
    });
    ref.read(partnerGroupThresholdProvider.future).then((g) {
      if (mounted && _group == null) setState(() => _group = _groupLoaded = g);
    }).catchError((_) {});
    ref.read(partnerSeatingProvider.future).then((v) {
      if (mounted && _seat == null) setState(() => _seat = _seatLoaded = v);
    }).catchError((_) {});
  }

  @override
  void dispose() {
    _distance.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final km = int.tryParse(_distance.text.replaceAll(RegExp(r'[^0-9]'), ''));
    var msg = 'Disponibilidade guardada.';
    try {
      if (_hours != null) {
        await saveMyOpeningHours(_hours!);
        ref.invalidate(partnerOpeningHoursProvider(_initial.id));
      }
      if (_group != null && _group != _groupLoaded) {
        await saveGroupThreshold(_group!);
        ref.invalidate(partnerGroupThresholdProvider);
      }
      final seat = _seat;
      final was = _seatLoaded;
      if (seat != null &&
          (was == null ||
              seat.seats != was.seats ||
              seat.perHour != was.perHour ||
              seat.tableMinutes != was.tableMinutes ||
              seat.groupMenusOnly != was.groupMenusOnly)) {
        await savePartnerSeating(seat);
        ref.invalidate(partnerSeatingProvider);
      }
      await ref.read(partnerProfileControllerProvider.notifier).updateBusinessInfo(
            acceptingRequests: _accepting,
            travelsForEvents: _travels,
            maxTravelDistanceKm: km != null && km > 0 && km <= 2000 ? km : null,
          );
    } catch (_) {
      msg = 'Não foi possível guardar. Tenta outra vez.';
    }
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    if (msg == 'Disponibilidade guardada.') Navigator.of(context).maybePop();
  }

  PartnerSeating _with({int? seats, int? perHour, int? minutes, bool? groupOnly, bool clearSeats = false, bool clearHour = false}) {
    final s = _seat ?? const PartnerSeating();
    return PartnerSeating(
      seats: clearSeats ? null : (seats ?? s.seats),
      perHour: clearHour ? null : (perHour ?? s.perHour),
      tableMinutes: minutes ?? s.tableMinutes,
      groupMenusOnly: groupOnly ?? s.groupMenusOnly,
    );
  }

  Widget _stepRow(String title, String sub, String value, VoidCallback? minus, VoidCallback? plus) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
              Text(sub, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
            ]),
          ),
          const SizedBox(width: 8),
          RoundStepper(value: value, onMinus: minus, onPlus: plus),
        ]),
      );

  /// Lugares (274): com eles, as mesas abaixo dos grupos ficam logo
  /// confirmadas quando há lugar; sem eles, aceitas tu cada reserva.
  List<Widget> _seatingRows() {
    final s = _seat;
    if (s == null) return const [];
    final seats = s.seats;
    final hour = s.perHour;
    return [
      _stepRow(
        'Lugares',
        seats == null ? 'Sem lugares, aceitas tu cada reserva' : 'Até $seats pessoas sentadas ao mesmo tempo',
        seats == null ? '—' : '$seats',
        seats == null ? null : () => setState(() => _seat = seats <= 2 ? _with(clearSeats: true) : _with(seats: seats - 2)),
        () => setState(() => _seat = _with(seats: seats == null ? 20 : seats + 2)),
      ),
      _stepRow(
        'Pessoas por hora',
        hour == null ? 'Sem limite por hora' : 'Para não encher a cozinha de uma vez',
        hour == null ? '—' : '$hour',
        hour == null ? null : () => setState(() => _seat = hour <= 2 ? _with(clearHour: true) : _with(perHour: hour - 2)),
        () => setState(() => _seat = _with(perHour: hour == null ? 20 : hour + 2)),
      ),
      _switch(Hi.userGroup, 'Grupos só com menu de grupo', 'A partir de ${_group ?? 9} pessoas, escolhem entre os teus menus de grupo',
          s.groupMenusOnly, (v) => setState(() => _seat = _with(groupOnly: v))),
      const SizedBox(height: 16),
      const Text('QUANTO TEMPO FICA UMA MESA',
          style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
      const SizedBox(height: 12),
      Row(children: [
        for (final (i, m) in const [90, 120, 150].indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _seat = _with(minutes: m)),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: s.tableMinutes == m ? AppTheme.action : AppTheme.inset,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(m == 90 ? '1 h 30' : (m == 120 ? '2 h' : '2 h 30'),
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: s.tableMinutes == m ? Colors.white : AppTheme.ink)),
              ),
            ),
          ),
        ],
      ]),
      const SizedBox(height: 8),
      Text('Uma mesa reservada às 20:00 fica livre às ${_endAt(s.tableMinutes)} para outra reserva.',
          style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
    ];
  }

  String _endAt(int m) {
    final t = 20 * 60 + m;
    return '${(t ~/ 60).toString().padLeft(2, '0')}:${(t % 60).toString().padLeft(2, '0')}';
  }

  Widget _switch(IconData icon, String label, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          // Sem ícones nas linhas (DESIGN.md §4).
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                Text(subtitle, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
              ],
            ),
          ),
          Switch(value: value, activeTrackColor: AppTheme.accentOliveDark, onChanged: onChanged),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(top: false, 
        child: ListView(
          padding: ( const EdgeInsets.only(bottom: 40)).add(EdgeInsets.only(top: MediaQuery.paddingOf(context).top)),
          children: [
            const PageHeader(title: 'Disponibilidade', centered: true),
            Padding(
              padding: const EdgeInsets.fromLTRB(AppTheme.screenMargin, 16, AppTheme.screenMargin, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Os grupos (mockup P4, «LUGARES»): o número define-se aqui
                  // uma só vez e vale para todos os menus de grupo.
                  const Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: Text('LUGARES',
                        style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Aceitas tu a partir de', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                          Text('Até ${(_group ?? 9) - 1} pessoas, com lugar, a reserva fica logo confirmada. A partir de ${_group ?? 9}, aceitas tu.',
                              style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                        ]),
                      ),
                      const SizedBox(width: 8),
                      RoundStepper(
                        value: '${_group ?? 9}',
                        onMinus: _group != null && _group! > 2 ? () => setState(() => _group = _group! - 1) : null,
                        onPlus: _group != null && _group! < 200 ? () => setState(() => _group = _group! + 1) : null,
                      ),
                    ]),
                  ),
                  ..._seatingRows(),
                  const SizedBox(height: 24),
                  // Horário de funcionamento: todos os dias de uma vez ou
                  // cada dia à parte (pedido 2026-11-25).
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text('HORÁRIO DE FUNCIONAMENTO',
                        style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
                  ),
                  if (_hours == null)
                    const SizedBox(height: 120, child: Center(child: CircularProgressIndicator(strokeWidth: 2.5)))
                  else
                    OpeningHoursEditor(value: _hours!, onChanged: (h) => setState(() => _hours = h)),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(4, 8, 4, 0),
                    child: Text('Aparece na tua página. Toca nas horas para mudar um dia; «Aplicar a todos» muda todos de uma vez.',
                        style: TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                  ),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text('PEDIDOS E DESLOCAÇÕES',
                        style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppTheme.line)),
                    child: Column(
                      children: [
                        _switch(Hi.calendarDays, 'Aceitar novos pedidos', 'Recebe pedidos de orçamento dos clientes.', _accepting,
                            (v) => setState(() => _accepting = v)),
                        const Divider(height: 1, thickness: 1, color: Color(0xFFD9D9D9)),
                        _switch(Hi.truck, 'Deslocações', 'Disponível para ir ao local do evento.', _travels,
                            (v) => setState(() => _travels = v)),
                      ],
                    ),
                  ),
                  if (_travels) ...[
                    const SizedBox(height: 20),
                    // Roda de números (pedido 2026-11-25).
                    WheelNumberField(
                      label: 'Até',
                      value: int.tryParse(_distance.text.replaceAll(RegExp(r'[^0-9]'), '')),
                      min: 5,
                      max: 500,
                      step: 5,
                      unit: 'km',
                      hint: 'Escolher a distância',
                      onChanged: (v) => setState(() => _distance.text = '$v'),
                    ),
                  ],
                  const SizedBox(height: 28),
                  AuthPrimaryButton(label: 'Guardar', loading: _saving, onPressed: _save),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
