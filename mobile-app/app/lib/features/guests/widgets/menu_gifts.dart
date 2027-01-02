import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/pending_deep_link.dart';
import '../../../core/supabase/supabase_config.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/hero_icons.dart';
import '../../../shared/public_link.dart';
import '../../../shared/utils_clipboard.dart';
import '../../../shared/widgets/brand_logos.dart';
import '../../../shared/widgets/estrela.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/section_frame.dart';
import '../../../shared/widgets/sized_network_image.dart';
import '../../../shared/widgets/snappy_tap.dart';
import '../../../shared/widgets/v2_kit.dart' show V2Avatar;
import '../../events/screens/ticket_pass_screens.dart' show brandQr;

// «Menus por dar» (pedido do Rafael, 2026-12-26/28; migração 276; mockups
// «Organizador, Convidados», 41c «Para quem é?», 41d «O link do menu» e
// «Convidado com o menu dado»): quem pagou menus sem nome dá-os a quem segue
// ou por link; quem recebe vê o menu uma vez, ao abrir a app.

const _ink = AppTheme.ink;
const _muted = AppTheme.inkMuted;
const _name16 = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _ink);
const _meta13 = TextStyle(fontSize: 13, color: _muted);
const _caps = TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: _muted);
const _tab = [FontFeature.tabularFigures()];

// ---------- dados ----------

/// Um grupo de menus iguais, pagos por mim sem nome, de uma reserva.
class UnnamedMenu {
  final String bookingId;
  final String name;
  final String? partnerName;
  final String? partnerLogo;
  final List<String> choiceIds;
  const UnnamedMenu(this.bookingId, this.name, this.partnerName, this.partnerLogo, this.choiceIds);

  int get qty => choiceIds.length;

  factory UnnamedMenu.fromRow(Map<String, dynamic> r) => UnnamedMenu(
        r['booking_id'] as String,
        (r['name'] as String?) ?? 'Menu',
        r['partner_name'] as String?,
        r['partner_logo'] as String?,
        [for (final id in (r['choice_ids'] as List? ?? const [])) id as String],
      );
}

/// Os menus por dar de um evento (vazio sem a migração 276 ou sem nenhum).
final unnamedMenusProvider = FutureProvider.autoDispose.family<List<UnnamedMenu>, String>((ref, eventId) async {
  try {
    final rows = await supabase.rpc('my_unnamed_menus', params: {'p_wedding_id': eventId});
    return [for (final r in (rows as List).cast<Map<String, dynamic>>()) UnnamedMenu.fromRow(r)];
  } catch (_) {
    return const [];
  }
});

/// Quem já tem menu no evento: guest_id → o nome do menu.
final eventMenuHoldersProvider = FutureProvider.autoDispose.family<Map<String, String>, String>((ref, eventId) async {
  try {
    final rows = await supabase.rpc('event_menu_holders', params: {'p_wedding_id': eventId});
    return {
      for (final r in (rows as List).cast<Map<String, dynamic>>())
        if (r['guest_id'] != null) r['guest_id'] as String: (r['name'] as String?) ?? 'Menu',
    };
  } catch (_) {
    return const {};
  }
});

/// Um menu que tenho neste evento (o «O teu menu, já pago» do convidado).
class MyEventMenu {
  final String choiceId;
  final String bookingId;
  final String menu;
  final String? partnerName;
  final String? partnerLogo;
  final bool paid;
  final bool paidByMe;
  final String? payerName;
  const MyEventMenu(this.choiceId, this.bookingId, this.menu, this.partnerName, this.partnerLogo, this.paid, this.paidByMe, this.payerName);
}

final myEventMenusProvider = FutureProvider.autoDispose.family<List<MyEventMenu>, String>((ref, eventId) async {
  try {
    final rows = await supabase.rpc('my_event_menus', params: {'p_wedding_id': eventId});
    return [
      for (final r in (rows as List).cast<Map<String, dynamic>>())
        MyEventMenu(r['choice_id'] as String, r['booking_id'] as String, (r['menu'] as String?) ?? 'Menu', r['partner_name'] as String?,
            r['partner_logo'] as String?, r['paid'] == true, r['paid_by_me'] == true, r['payer_name'] as String?),
    ];
  } catch (_) {
    return const [];
  }
});

String menuGiftUrl(String token) => publicLink('/menu/$token');

String _errText(Object e) {
  final s = e.toString();
  if (s.contains('already_has_menu')) return 'Essa pessoa já tem um menu neste jantar.';
  if (s.contains('link_used')) return 'Este link já foi usado.';
  if (s.contains('own_link')) return 'Este link é teu: envia-o a quem vai.';
  if (s.contains('invalid_state')) return 'Esta reserva já não está ativa.';
  if (s.contains('not_found')) return 'Este link já não existe.';
  return 'Não foi possível. Tenta outra vez.';
}

// ---------- aba Convidados: «MENUS POR DAR» ----------

/// A secção «MENUS POR DAR» da aba Convidados do organizador: uma linha por
/// menu igual com o «−» / «+» para escolher quantos se dão e «Dar a…», e
/// «Dar os N de uma vez». Sem menus por dar, não aparece.
class UnnamedMenusSection extends ConsumerStatefulWidget {
  final String eventId;
  final String eventName;
  const UnnamedMenusSection({super.key, required this.eventId, required this.eventName});

  @override
  ConsumerState<UnnamedMenusSection> createState() => _UnnamedMenusSectionState();
}

class _UnnamedMenusSectionState extends ConsumerState<UnnamedMenusSection> {
  final _qty = <String, int>{};

  String _key(UnnamedMenu m) => '${m.bookingId}|${m.name}';

  Future<void> _give(List<UnnamedMenu> all, UnnamedMenu m) async {
    final n = (_qty[_key(m)] ?? 1).clamp(1, m.qty);
    await showGiveMenuSheet(context, eventId: widget.eventId, menuName: m.name, choiceIds: m.choiceIds.take(n).toList(), all: all, eventName: widget.eventName);
    ref.invalidate(unnamedMenusProvider(widget.eventId));
    ref.invalidate(eventMenuHoldersProvider(widget.eventId));
  }

  Future<void> _giveAll(List<UnnamedMenu> all) async {
    await showGroupLinkSheet(context, all: all, eventName: widget.eventName);
    ref.invalidate(unnamedMenusProvider(widget.eventId));
  }

  @override
  Widget build(BuildContext context) {
    final menus = ref.watch(unnamedMenusProvider(widget.eventId)).value ?? const <UnnamedMenu>[];
    if (menus.isEmpty) return const SizedBox.shrink();
    final total = menus.fold<int>(0, (n, m) => n + m.qty);
    return SectionFrame(title: 'Menus por dar ($total)', children: [
      const SizedBox(height: 4),
      const Text('Pagaste-os sem nome. Ficam teus até os dares a alguém.', style: _meta13),
      const SizedBox(height: 4),
      for (var i = 0; i < menus.length; i++)
        Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(border: i == 0 ? null : const Border(top: BorderSide(color: AppTheme.line))),
          child: Row(children: [
            _Square(url: menus[i].partnerLogo, size: 52),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(menus[i].name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _name16),
                const SizedBox(height: 2),
                Text('${menus[i].qty} por dar', style: _meta13),
              ]),
            ),
            const SizedBox(width: 8),
            _Stepper(
              value: (_qty[_key(menus[i])] ?? 1).clamp(1, menus[i].qty),
              max: menus[i].qty,
              label: menus[i].name,
              onChanged: (v) => setState(() => _qty[_key(menus[i])] = v),
            ),
            const SizedBox(width: 10),
            _Btn('Dar a…', small: true, outlined: true, onTap: () => _give(menus, menus[i])),
          ]),
        ),
      const SizedBox(height: 2),
      const Text('Escolhe quantos dás e a quem. Cada um recebe o seu link.', style: _meta13),
      const SizedBox(height: 14),
      _Btn('Dar os $total de uma vez', outlined: true, onTap: () => _giveAll(menus)),
    ]);
  }
}

// ---------- popup «Para quem é?» (41c) ----------

class _Person {
  final String id;
  final String name;
  final String? avatarUrl;
  final String? username;
  const _Person(this.id, this.name, this.avatarUrl, this.username);
}

Future<void> showGiveMenuSheet(
  BuildContext context, {
  required String eventId,
  required String menuName,
  required List<String> choiceIds,
  required List<UnnamedMenu> all,
  required String eventName,
}) =>
    showIslandSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _GiveMenuSheet(eventId: eventId, menuName: menuName, choiceIds: choiceIds, all: all, eventName: eventName),
    );

class _GiveMenuSheet extends StatefulWidget {
  final String eventId;
  final String menuName;
  final List<String> choiceIds;
  final List<UnnamedMenu> all;
  final String eventName;
  const _GiveMenuSheet({required this.eventId, required this.menuName, required this.choiceIds, required this.all, required this.eventName});

  @override
  State<_GiveMenuSheet> createState() => _GiveMenuSheetState();
}

class _GiveMenuSheetState extends State<_GiveMenuSheet> {
  final _search = TextEditingController();
  List<_Person>? _people;
  final _picked = <String>[];
  String? _token;
  bool _busy = false;
  bool _copied = false;

  int get _n => widget.choiceIds.length;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final rows = await supabase.rpc('event_followed_people', params: {'p_wedding_id': widget.eventId});
      final list = <_Person>[
        for (final r in (rows as List).cast<Map<String, dynamic>>())
          _Person(
            r['id'] as String,
            ((r['full_name'] as String?)?.trim().isNotEmpty ?? false) ? (r['full_name'] as String).trim() : 'Sem nome',
            r['avatar_url'] as String?,
            r['username'] as String?,
          ),
      ];
      if (mounted) setState(() => _people = list);
    } catch (_) {
      if (mounted) setState(() => _people = const []);
    }
  }

  /// O link destes menus (cria-o na primeira vez).
  Future<String?> _link() async {
    if (_token != null) return menuGiftUrl(_token!);
    try {
      final t = await supabase.rpc('create_menu_link', params: {'p_choice_ids': widget.choiceIds});
      _token = t as String;
      return menuGiftUrl(_token!);
    } catch (e) {
      _snack(_errText(e));
      return null;
    }
  }

  String _text(String url) => _n == 1
      ? 'Paguei-te o ${widget.menuName} no ${widget.eventName}. Abre para ficares com ele: $url'
      : 'Paguei $_n menus no ${widget.eventName}. Abre e fica com um: $url';

  void _snack(String s) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));
  }

  Future<void> _whatsapp() async {
    final url = await _link();
    if (url == null) return;
    await launchUrl(Uri.parse('https://wa.me/?text=${Uri.encodeComponent(_text(url))}'), mode: LaunchMode.externalApplication);
  }

  Future<void> _copy() async {
    final url = await _link();
    if (url == null) return;
    final ok = await copyText(url);
    if (mounted) setState(() => _copied = ok);
  }

  Future<void> _qr() async {
    final url = await _link();
    if (url == null || !mounted) return;
    showIslandSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('O QR do menu', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _ink)),
          const SizedBox(height: 4),
          Text(_n == 1 ? 'Serve uma vez: quem o ler fica com o menu.' : 'Cada pessoa que o ler fica com um menu.', style: _meta13),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
            child: brandQr(url, 220, label: 'QR do menu'),
          ),
        ]),
      ),
    );
  }

  Future<void> _more() async {
    final url = await _link();
    if (url == null) return;
    try {
      await SharePlus.instance.share(ShareParams(text: _text(url)));
    } catch (_) {}
  }

  Future<void> _give() async {
    if (_picked.isEmpty || _busy) return;
    setState(() => _busy = true);
    var failed = 0;
    String? err;
    for (var i = 0; i < _picked.length && i < _n; i++) {
      try {
        await supabase.rpc('give_menu', params: {'p_choice_id': widget.choiceIds[i], 'p_profile_id': _picked[i]});
      } catch (e) {
        failed++;
        err = _errText(e);
      }
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (failed > 0) {
      _snack(err ?? 'Não foi possível. Tenta outra vez.');
      return;
    }
    Navigator.of(context).pop();
    _snack(_picked.length == 1 ? 'Menu dado' : '${_picked.length} menus dados');
  }

  Widget _person(_Person p) {
    final on = _picked.contains(p.id);
    final first = p.name.split(' ').first;
    return SnappyTap(
      onTap: () => setState(() {
        if (on) {
          _picked.remove(p.id);
        } else {
          if (_picked.length >= _n) _picked.removeAt(0);
          _picked.add(p.id);
        }
      }),
      semanticLabel: first,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Stack(clipBehavior: Clip.none, children: [
          V2Avatar(p.name, size: 56, imageUrl: p.avatarUrl),
          if (on)
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.action, border: Border.all(color: Colors.white, width: 2)),
                child: const Icon(Hi.check, size: 12, color: Colors.white),
              ),
            ),
        ]),
        const SizedBox(height: 6),
        Text(first,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, fontWeight: on ? FontWeight.w700 : FontWeight.w600, color: on ? _ink : _muted)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final q = _search.text.trim().toLowerCase();
    final all = _people;
    final list = all == null
        ? null
        : q.isEmpty
            ? all
            : all.where((p) => p.name.toLowerCase().contains(q) || (p.username ?? '').toLowerCase().contains(q)).toList();
    final total = widget.all.fold<int>(0, (n, m) => n + m.qty);
    final firstPicked = _picked.isEmpty ? null : all?.where((p) => p.id == _picked.first).firstOrNull;

    Widget people;
    if (list == null) {
      people = const SizedBox(height: 84, child: Center(child: CircularProgressIndicator(strokeWidth: 2.5, color: AppTheme.action)));
    } else if (list.isEmpty) {
      people = SizedBox(
        height: 84,
        child: Center(
          child: Text(q.isNotEmpty ? 'Ninguém com esse nome.' : 'Ainda não segues ninguém. Envia o link por baixo.',
              textAlign: TextAlign.center, style: _meta13),
        ),
      );
    } else {
      people = SizedBox(
        height: 84,
        child: PageView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: (list.length + 3) ~/ 4,
          itemBuilder: (_, page) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (var k = 0; k < 4; k++) Expanded(child: page * 4 + k < list.length ? _person(list[page * 4 + k]) : const SizedBox()),
          ]),
        ),
      );
    }

    final String cta = _picked.isEmpty
        ? (_n == 1 ? 'Escolhe a quem dar' : 'Escolhe a quem dar os $_n')
        : _picked.length == 1
            ? 'Dar a ${firstPicked?.name.split(' ').first ?? 'quem escolheste'}'
            : 'Dar a ${_picked.length} pessoas';

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 16 + mq.padding.bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Para quem é?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _ink)),
        const SizedBox(height: 2),
        Text(_n == 1 ? '${widget.menuName}, já pago por ti.' : '$_n ${widget.menuName}, já pagos por ti.', style: _meta13),
        const SizedBox(height: 14),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
          child: Row(children: [
            const Icon(Hi.magnifyingGlass, size: 18, color: _muted),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _search,
                style: const TextStyle(fontSize: 15, color: _ink),
                decoration: const InputDecoration(
                  isCollapsed: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: 'Procurar quem segues',
                  hintStyle: TextStyle(fontSize: 15, color: Color(0xFF8A8580)),
                ),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 20),
        const Text('QUEM SEGUES', style: _caps),
        const SizedBox(height: 14),
        people,
        const SizedBox(height: 18),
        const Divider(height: 1, thickness: 1, color: AppTheme.line),
        const SizedBox(height: 16),
        const Text('NÃO TEM CONTA? ENVIA O LINK', style: _caps),
        const SizedBox(height: 14),
        Row(children: [
          _Way(null, 'WhatsApp', _whatsapp, logo: const WhatsAppLogo(size: 26)),
          _Way(_copied ? Hi.check : Hi.documentDuplicate, _copied ? 'Copiado' : 'Copiar link', _copy),
          _Way(Hi.qrCode, 'QR', _qr),
          _Way(Hi.share, 'Mais', _more),
        ]),
        const SizedBox(height: 12),
        Text(
            _n == 1
                ? 'O link é só deste menu e serve uma vez: quem o abrir fica com ele. Se não deres a ninguém, fica teu: no restaurante conta como teu.'
                : 'O link é só destes $_n menus: cada pessoa que o abre fica com um. Os que não deres ficam teus.',
            style: _meta13),
        if (total > _n || widget.all.length > 1) ...[
          const SizedBox(height: 14),
          const Divider(height: 1, thickness: 1, color: AppTheme.line),
          SnappyTap(
            onTap: () async {
              Navigator.of(context).pop();
              await showGroupLinkSheet(context, all: widget.all, eventName: widget.eventName);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Dar os $total de uma vez', style: _name16),
                    const SizedBox(height: 2),
                    const Text('Um link para o grupo: cada um fica com um dos menus livres.', style: _meta13),
                  ]),
                ),
                const SizedBox(width: 8),
                const Icon(Hi.chevronRight, size: 20, color: _ink),
              ]),
            ),
          ),
        ],
        const SizedBox(height: 14),
        _Btn(cta, big: true, busy: _busy, onTap: _picked.isEmpty ? null : _give),
      ]),
    );
  }
}

/// «Dar os N de uma vez»: um só link para o grupo (cada um que o abre fica
/// com um dos menus livres, até acabarem).
Future<void> showGroupLinkSheet(BuildContext context, {required List<UnnamedMenu> all, required String eventName}) async {
  final ids = [for (final m in all) ...m.choiceIds];
  final byBooking = <String, List<String>>{};
  for (final m in all) {
    byBooking.putIfAbsent(m.bookingId, () => []).addAll(m.choiceIds);
  }
  // Um link por reserva (cada link é de uma só reserva); normalmente é uma.
  final urls = <String>[];
  try {
    for (final list in byBooking.values) {
      final t = await supabase.rpc('create_menu_link', params: {'p_choice_ids': list});
      urls.add(menuGiftUrl(t as String));
    }
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_errText(e))));
    return;
  }
  if (!context.mounted) return;
  final text = 'Paguei ${ids.length} menus no $eventName. Abre e fica com um: ${urls.join(' ')}';
  await showIslandSheet(
    context: context,
    builder: (ctx) {
      var copied = false;
      return StatefulBuilder(
        builder: (ctx, set) => Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 16 + MediaQuery.of(ctx).padding.bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Dar os ${ids.length} de uma vez', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _ink)),
            const SizedBox(height: 2),
            const Text('Um link para o grupo.', style: _meta13),
            const SizedBox(height: 18),
            Row(children: [
              _Way(null, 'WhatsApp',
                  () => launchUrl(Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}'), mode: LaunchMode.externalApplication),
                  logo: const WhatsAppLogo(size: 26)),
              _Way(copied ? Hi.check : Hi.documentDuplicate, copied ? 'Copiado' : 'Copiar link', () async {
                final ok = await copyText(urls.join('\n'));
                set(() => copied = ok);
              }),
              _Way(Hi.share, 'Mais', () async {
                try {
                  await SharePlus.instance.share(ShareParams(text: text));
                } catch (_) {}
              }),
            ]),
            const SizedBox(height: 12),
            const Text(
                'Cada pessoa que abre o link fica com um dos menus livres, até acabarem. Para menus diferentes, como o da criança, usa o «Dar a…» desse menu. Os que sobrarem ficam teus.',
                style: _meta13),
          ]),
        ),
      );
    },
  );
}

// ---------- página do menu dado (41d e ao abrir a app) ----------

/// O que a página mostra.
class GivenMenuInfo {
  final String giver;
  final String menu;
  final String event;
  final String? partnerName;
  final String? partnerLogo;
  final DateTime? date;
  final String? time;
  final String? weddingId;
  final String? choiceId;
  final bool active;
  const GivenMenuInfo({
    required this.giver,
    required this.menu,
    required this.event,
    this.partnerName,
    this.partnerLogo,
    this.date,
    this.time,
    this.weddingId,
    this.choiceId,
    this.active = true,
  });

  String get when {
    if (date == null) return '';
    const wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    const mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];
    final d = date!;
    final t = time == null || time!.length < 5 ? '' : ' ${time!.substring(0, 5)}';
    return '${wd[d.weekday - 1]} ${d.day} ${mo[d.month - 1]}$t';
  }

  factory GivenMenuInfo.fromRow(Map<String, dynamic> r) => GivenMenuInfo(
        giver: ((r['giver'] as String?)?.trim().isNotEmpty ?? false) ? (r['giver'] as String).trim() : 'Alguém',
        menu: (r['menu'] as String?) ?? 'Menu',
        event: (r['event'] as String?) ?? '',
        partnerName: r['partner_name'] as String? ?? r['partner'] as String?,
        partnerLogo: r['partner_logo'] as String?,
        date: DateTime.tryParse((r['event_date'] ?? r['date'] ?? '') as String),
        time: (r['event_time'] ?? r['time']) as String?,
        weddingId: r['wedding_id'] as String?,
        choiceId: r['choice_id'] as String?,
        active: r['active'] != false,
      );
}

/// Os menus que me deram e ainda não vi.
Future<List<GivenMenuInfo>> fetchGivenMenus() async {
  try {
    final rows = await supabase.rpc('my_given_menus');
    return [for (final r in (rows as List).cast<Map<String, dynamic>>()) GivenMenuInfo.fromRow(r)];
  } catch (_) {
    return const [];
  }
}

bool _givenChecked = false;

/// Ao abrir a app (Meus eventos): o menu que me deram, em ecrã inteiro,
/// uma vez por menu.
Future<void> checkGivenMenusOnOpen(BuildContext context) async {
  if (_givenChecked) return;
  _givenChecked = true;
  final list = await fetchGivenMenus();
  if (list.isEmpty || !context.mounted) return;
  context.push('/menu-recebido', extra: list.first);
}

/// A página do menu dado: [token] quando se abre o link (41d), [received]
/// quando aparece ao abrir a app.
class MenuGiftScreen extends StatefulWidget {
  final String? token;
  final GivenMenuInfo? received;
  const MenuGiftScreen({super.key, this.token, this.received});

  @override
  State<MenuGiftScreen> createState() => _MenuGiftScreenState();
}

class _MenuGiftScreenState extends State<MenuGiftScreen> {
  GivenMenuInfo? _info;
  bool _loading = true;
  bool _busy = false;
  String? _error;
  final _allergies = TextEditingController();
  bool _none = true;

  @override
  void initState() {
    super.initState();
    _allergies.addListener(() {
      final none = _allergies.text.trim().isEmpty;
      if (none != _none) setState(() => _none = none);
    });
    if (widget.received != null) {
      _info = widget.received;
      _loading = false;
    } else {
      _load();
    }
  }

  @override
  void dispose() {
    _allergies.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final r = await supabase.rpc('menu_link_info', params: {'p_token': widget.token});
      if (!mounted) return;
      if (r == null) {
        setState(() {
          _error = 'Este link já não existe.';
          _loading = false;
        });
        return;
      }
      final m = Map<String, dynamic>.from(r as Map);
      final left = (m['left'] as num?)?.toInt() ?? 0;
      setState(() {
        _info = GivenMenuInfo.fromRow(m);
        if (left == 0) _error = 'Este link já foi usado.';
        if (m['active'] == false) _error = 'Esta reserva já não está ativa.';
        _loading = false;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Não foi possível abrir o link.';
          _loading = false;
        });
      }
    }
  }

  String? get _allergyText => _allergies.text.trim().isEmpty ? null : _allergies.text.trim();

  Future<void> _continue() async {
    if (_busy) return;
    final i = _info;
    if (i == null) return;
    if (widget.token != null && supabase.auth.currentUser == null) {
      // Sem conta: entra ou cria conta e volta aqui.
      PendingDeepLink.save('/menu/${widget.token}');
      context.go('/welcome');
      return;
    }
    setState(() => _busy = true);
    try {
      String? wedding = i.weddingId;
      if (widget.token != null) {
        final r = await supabase.rpc('claim_menu_link', params: {'p_token': widget.token, 'p_allergies': _allergyText});
        wedding = (r as Map)['wedding_id'] as String? ?? wedding;
      } else if (i.choiceId != null) {
        await supabase.rpc('seen_given_menu', params: {'p_choice_id': i.choiceId, 'p_allergies': _allergyText});
      }
      if (!mounted) return;
      context.go(wedding == null ? '/meus-eventos' : '/guest-home/$wedding');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_errText(e))));
    }
  }

  Future<void> _later() async {
    final id = _info?.choiceId;
    if (id != null) {
      try {
        await supabase.rpc('seen_given_menu', params: {'p_choice_id': id});
      } catch (_) {}
    }
    if (mounted) context.go('/meus-eventos');
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final i = _info;
    final fromLink = widget.token != null;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(children: [
        Column(children: [
          // O restaurante no topo (DESIGN.md §0).
          Container(
            padding: EdgeInsets.fromLTRB(fromLink ? 8 : 20, mq.padding.top + 10, 20, 10),
            decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
            child: Row(children: [
              if (fromLink) ...[
                Semantics(
                  button: true,
                  label: 'Voltar',
                  child: SnappyTap(
                    onTap: () => context.canPop() ? context.pop() : context.go('/meus-eventos'),
                    child: const SizedBox(width: 44, height: 44, child: Icon(Hi.chevronLeft, size: 24, color: _ink)),
                  ),
                ),
                const SizedBox(width: 4),
              ],
              _Square(url: i?.partnerLogo, size: 52),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(i?.partnerName ?? 'Restaurante', maxLines: 1, overflow: TextOverflow.ellipsis, style: _name16),
                  if (i != null && i.when.isNotEmpty) ...[const SizedBox(height: 2), Text(i.when, style: _meta13)],
                ]),
              ),
            ]),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(strokeWidth: 2.5, color: AppTheme.action))
                : LayoutBuilder(
                    builder: (ctx, c) => SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20, 0, 20, 180 + mq.padding.bottom),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: c.maxHeight - 180 - mq.padding.bottom),
                        child: Column(
                          // Uma só mensagem: um pouco acima do meio.
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 24),
                            EstrelaMascot(_error == null ? Estrela.apaixonada : Estrela.triste, size: 120),
                            const SizedBox(height: 24),
                            Text(
                              _error ?? '${i?.giver ?? 'Alguém'} pagou-te o ${i?.menu ?? 'menu'}',
                              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: _ink, height: 1.15),
                            ),
                            if (_error == null && i != null) ...[
                              const SizedBox(height: 4),
                              Text([i.event, i.when].where((s) => s.isNotEmpty).join(', '), style: _meta13),
                              const SizedBox(height: 24),
                              const Text('AS TUAS ALERGIAS', style: _caps),
                              const SizedBox(height: 12),
                              Row(children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 52,
                                    child: TextField(
                                      controller: _allergies,
                                      style: const TextStyle(fontSize: 15, color: _ink),
                                      decoration: InputDecoration(
                                        hintText: 'Ex.: sem glúten',
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: _ink, width: 1.5)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: _ink, width: 2)),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SnappyTap(
                                  onTap: () => _allergies.clear(),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 150),
                                    height: 52,
                                    padding: const EdgeInsets.symmetric(horizontal: 18),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: _none ? AppTheme.action : AppTheme.inset, borderRadius: BorderRadius.circular(6)),
                                    child: Text('Nenhuma',
                                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _none ? Colors.white : _ink)),
                                  ),
                                ),
                              ]),
                              if (!fromLink) ...[
                                const SizedBox(height: 10),
                                const Text('Depois escolhes bebidas e sobremesas, se quiseres. Se fechares, fica no «Para fazer».',
                                    style: _meta13),
                              ],
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        ]),
        if (!_loading)
          Positioned(
            left: 20,
            right: 20,
            bottom: (mq.padding.bottom > 20 ? mq.padding.bottom : 20),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
                boxShadow: const [BoxShadow(color: Color(0x1F171713), blurRadius: 24, offset: Offset(0, 8))],
              ),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (_error != null)
                  _Btn('Ir para os meus eventos', big: true, radius: 23, onTap: () => context.go('/meus-eventos'))
                else ...[
                  _Btn('É meu, continuar', big: true, radius: 23, busy: _busy, onTap: _continue),
                  const SizedBox(height: 8),
                  if (fromLink)
                    const Text('Depois escolhes bebidas e sobremesas, se quiseres', textAlign: TextAlign.center, style: _meta13)
                  else
                    SnappyTap(
                      onTap: _later,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 4),
                        child: Text('Agora não',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFFA19D98))),
                      ),
                    ),
                ],
              ]),
            ),
          ),
      ]),
    );
  }
}

// ---------- peças ----------

class _Square extends StatelessWidget {
  final String? url;
  final double size;
  const _Square({required this.url, required this.size});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
        child: url == null ? null : SizedNetworkImage(url!, fit: BoxFit.cover),
      );
}

class _Stepper extends StatelessWidget {
  final int value;
  final int max;
  final String label;
  final ValueChanged<int> onChanged;
  const _Stepper({required this.value, required this.max, required this.label, required this.onChanged});

  Widget _round(IconData icon, String l, VoidCallback? on) => Semantics(
        button: true,
        label: l,
        child: SnappyTap(
          onTap: on,
          child: Opacity(
            opacity: on == null ? 0.35 : 1,
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(color: AppTheme.inset, shape: BoxShape.circle),
              child: Icon(icon, size: 16, color: _ink),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        _round(Hi.minus, 'Menos $label', value > 1 ? () => onChanged(value - 1) : null),
        SizedBox(
          width: 28,
          child: Text('$value',
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _ink, fontFeatures: _tab)),
        ),
        _round(Hi.plus, 'Mais $label', value < max ? () => onChanged(value + 1) : null),
      ]);
}

class _Way extends StatelessWidget {
  final IconData? icon;
  final String label;
  final VoidCallback onTap;
  final Widget? logo;
  const _Way(this.icon, this.label, this.onTap, {this.logo});
  @override
  Widget build(BuildContext context) => Expanded(
        child: SnappyTap(
          onTap: onTap,
          semanticLabel: label,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(color: AppTheme.inset, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: logo ?? Icon(icon, size: 22, color: _ink),
            ),
            const SizedBox(height: 6),
            Text(label, maxLines: 1, style: const TextStyle(fontSize: 13, color: _ink)),
          ]),
        ),
      );
}

class _Btn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool outlined;
  final bool small;
  final bool big;
  final bool busy;
  final double? radius;
  const _Btn(this.label, {this.onTap, this.outlined = false, this.small = false, this.big = false, this.busy = false, this.radius});

  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: busy ? null : onTap,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 150),
          opacity: onTap == null ? 0.4 : 1,
          child: Container(
            height: small ? 32 : (big ? 52 : 44),
            padding: EdgeInsets.symmetric(horizontal: small ? 12 : 20),
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: outlined ? Colors.white : AppTheme.action,
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(radius ?? AppRadius.button),
                side: outlined ? const BorderSide(color: _ink, width: 1.5) : BorderSide.none,
              ),
            ),
            child: busy
                ? SizedBox(
                    width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.5, color: outlined ? _ink : Colors.white))
                : Text(label,
                    maxLines: 1,
                    style: TextStyle(
                        fontSize: small ? 13 : 15, fontWeight: FontWeight.w700, color: outlined ? _ink : Colors.white)),
          ),
        ),
      );
}
