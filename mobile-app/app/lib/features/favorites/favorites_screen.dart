import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/events/events_providers.dart';
import '../../core/events/external_events.dart';
import '../../core/events/interests.dart';
import '../../core/models/models.dart';
import '../../core/partners/favorite_partners_controller.dart';
import '../../core/partners/partner_providers.dart';
import '../../core/supabase/supabase_config.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/hero_icons.dart';
import '../../shared/text_case.dart';
import '../../shared/widgets/dense_card.dart' show PriceBox;
import '../../shared/widgets/estrela.dart';
import '../../shared/widgets/line_tabs.dart';
import '../../shared/widgets/map_pill_button.dart';
import '../../shared/widgets/opening_hours.dart';
import '../../shared/widgets/page_kit.dart';
import '../../shared/widgets/pay_alert_card.dart' show SoftPill, SoftTone;
import '../../shared/widgets/press_scale.dart';
import '../../shared/widgets/snappy_tap.dart';
import '../events/screens/external_event_screen.dart' show externalEventPrice;
import '../partners/screens/partner_detail_screen.dart';
import '../partners/widgets/partner_cards.dart' show FavoriteHeart, PartnerPhoto, partnerPrice;
import '../../shared/widgets/partner_badges.dart';
import '../events/widgets/interest_row.dart' show InterestedTag;

const _faded = Color(0xFFA19D98);
const _wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const _mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];

/// Favoritos (mockups «Favoritos, eventos / parceiros / vazio», 2026-12-27):
/// voltar, «Favoritos» 28 + «O que guardaste com o coração» 13 e as abas
/// Eventos / Parceiros. Os mais próximos primeiro; «JÁ PASSOU» e «FECHADO
/// AGORA» à parte, a cinzento. Abre na aba de onde se veio.
class FavoritesScreen extends ConsumerStatefulWidget {
  final bool partners;
  const FavoritesScreen({super.key, this.partners = false});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  late int _tab = widget.partners ? 1 : 0;

  @override
  Widget build(BuildContext context) {
    final me = supabase.auth.currentUser?.id;
    final interests = me == null ? const <ProfileInterest>[] : (ref.watch(profileInterestsProvider(me)).value ?? const <ProfileInterest>[]);
    final favIds = ref.watch(favoritePartnersControllerProvider.select((s) => s.partnerIds));
    final partners = [for (final p in ref.watch(partnersProvider(null)).value ?? const <Partner>[]) if (favIds.contains(p.id)) p];

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    bool past(ProfileInterest i) => i.date != null && DateTime(i.date!.year, i.date!.month, i.date!.day).isBefore(today);
    final next = [for (final i in interests) if (!past(i)) i]
      ..sort((a, b) => (a.date ?? DateTime(2100)).compareTo(b.date ?? DateTime(2100)));
    final gone = [for (final i in interests) if (past(i)) i]..sort((a, b) => b.date!.compareTo(a.date!));

    final hours = {for (final p in partners) p.id: ref.watch(partnerOpeningHoursProvider(p.id)).value};
    bool closed(Partner p) => hours[p.id] != null && !hours[p.id]!.isOpenNow();
    final open = [for (final p in partners) if (!closed(p)) p];
    final shut = [for (final p in partners) if (closed(p)) p];

    final children = <Widget>[
      const KitHeader(),
      const KitTitle('Favoritos', subtitle: 'O que guardaste com o coração'),
      const SizedBox(height: 8),
      LineTabs(
        accent: true,
        tabs: [LineTab('Eventos', count: next.length), LineTab('Parceiros', count: partners.length)],
        selected: _tab,
        onSelect: (i) => setState(() => _tab = i),
      ),
      if (_tab == 0) ...[
        if (interests.isEmpty)
          const _Empty('Ainda sem eventos guardados', 'Toca no coração de um evento para o guardares aqui.')
        else ...[
          for (final i in next) _EventRow(i),
          if (gone.isNotEmpty) ...[
            const _Caps('JÁ PASSOU'),
            for (final i in gone) _EventRow(i, faded: true),
          ],
        ],
      ] else ...[
        if (partners.isEmpty)
          const _Empty('Ainda sem parceiros guardados', 'Toca no coração de um parceiro para o guardares aqui.')
        else ...[
          for (final p in open) _PartnerRow(p, hours: hours[p.id]),
          if (shut.isNotEmpty) ...[
            const _Caps('FECHADO AGORA'),
            for (final p in shut) _PartnerRow(p, hours: hours[p.id], faded: true),
          ],
        ],
      ],
      const SizedBox(height: 110),
    ];
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(children: [
        KitPage(pinnedBack: true, onBack: () => context.pop(), children: children),
        // «Ver mapa» a flutuar em baixo (mockups dos Favoritos).
        Positioned(
          left: 0,
          right: 0,
          bottom: MediaQuery.paddingOf(context).bottom + 24,
          child: Center(child: MapPillButton(onTap: () => context.push(_tab == 1 ? '/mapa?de=parceiros' : '/mapa'))),
        ),
      ]),
    );
  }
}

class _Caps extends StatelessWidget {
  final String text;
  const _Caps(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(AppTheme.screenMargin, 24, AppTheme.screenMargin, 4),
        child: Text(text, style: const TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
      );
}

class _Empty extends StatelessWidget {
  final String title;
  final String text;
  const _Empty(this.title, this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
        child: Column(children: [
          const ExcludeSemantics(child: EstrelaMascot(Estrela.dormir, size: 96)),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          const SizedBox(height: 4),
          Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
        ]),
      );
}

/// Linha de um favorito: foto 76 com cantos 6 e a sombra, nome 16, meta 13,
/// a pílula suave do aviso; à direita o coração, o preço e o botão verde 32.
class _Row extends StatelessWidget {
  final Widget photo;
  final String title;
  final Widget? badges;
  final List<String> meta;
  final Widget? status;
  final Widget? pill;
  final Widget heart;
  final (String, String)? price;
  final String? cta;
  final VoidCallback onTap;
  final bool faded;
  const _Row({
    required this.photo,
    required this.title,
    required this.meta,
    required this.heart,
    required this.onTap,
    this.badges,
    this.status,
    this.pill,
    this.price,
    this.cta,
    this.faded = false,
  });

  @override
  Widget build(BuildContext context) {
    final ink = faded ? _faded : AppTheme.ink;
    final muted = faded ? _faded : AppTheme.inkMuted;
    return SnappyTap(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppTheme.screenMargin),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Opacity(opacity: faded ? 0.5 : 1, child: photo),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Flexible(
                  child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink)),
                ),
                if (badges != null) ...[const SizedBox(width: 4), Opacity(opacity: faded ? 0.5 : 1, child: badges!)],
              ]),
              const SizedBox(height: 2),
              for (final m in meta)
                if (m.isNotEmpty) Text(m, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, color: muted)),
              if (status != null) ...[const SizedBox(height: 2), status!],
              if (pill != null) ...[const SizedBox(height: 6), pill!],
            ]),
          ),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            heart,
            if (price != null) ...[const SizedBox(height: 4), PriceBox(price!.$1, price!.$2, outlined: true)],
            if (cta != null) ...[
              const SizedBox(height: 8),
              PressScale(
                child: SizedBox(
                  height: 32,
                  child: FilledButton(
                    onPressed: onTap,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text(cta!),
                  ),
                ),
              ),
            ],
          ]),
        ]),
      ),
    );
  }
}

class _EventRow extends ConsumerWidget {
  final ProfileInterest i;
  final bool faded;
  const _EventRow(this.i, {this.faded = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = i.date;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = d == null ? null : DateTime(d.year, d.month, d.day);
    final t = (i.time ?? '').isEmpty ? '' : ' ${i.time!.substring(0, i.time!.length.clamp(0, 5))}';
    final when = day == null ? '' : (day == today ? 'Hoje$t' : '${_wd[day.weekday - 1]} ${day.day} ${_mo[day.month - 1]}$t');
    final left = day?.difference(today).inDays;

    // O preço: dos eventos da À Nossa! ou dos reais.
    (String, String)? price;
    if (i.external) {
      final e = (ref.watch(externalEventsProvider).value ?? const <ExternalEvent>[]).where((e) => e.id == i.id).firstOrNull;
      if (e != null) price = e.isFree ? ('ENTRADA', 'Grátis') : ('ENTRADA', externalEventPrice(e).$2);
    } else {
      final e = (ref.watch(publicEventsProvider).value ?? const <PublicEvent>[]).where((e) => e.eventId == i.id).firstOrNull;
      if (e != null) price = ('ENTRADA', e.isPaid ? e.priceLabel.replaceAll(' por pessoa', '') : 'Grátis');
    }
    price ??= i.free ? ('ENTRADA', 'Grátis') : null;

    Widget? pill;
    if (!faded && left != null && left > 0 && left <= 7) {
      pill = SoftPill(left == 1 ? 'Falta 1 dia' : 'Faltam $left dias', SoftTone.pending);
    }
    final route = i.external ? '/evento-real/${i.id}' : '/evento/${i.id}';
    return _Row(
      faded: faded,
      photo: i.cover == null
          ? Container(color: const Color(0xFF3A3733), alignment: Alignment.center, child: const Icon(Hi.calendar, size: 24, color: Colors.white))
          : Image.network(i.cover!, fit: BoxFit.cover, errorBuilder: (_, _, _) => const ColoredBox(color: Color(0xFF3A3733))),
      title: capFirst(i.title ?? 'Evento'),
      meta: [when, i.place ?? ''],
      pill: pill,
      heart: InterestedTag(eventId: i.id, external: i.external, iconOnly: true),
      price: faded ? null : price,
      cta: faded ? null : (i.free ? 'Ver' : 'Comprar'),
      onTap: () => context.push(route),
    );
  }
}

class _PartnerRow extends StatelessWidget {
  final Partner partner;
  final OpeningHours? hours;
  final bool faded;
  const _PartnerRow(this.partner, {this.hours, this.faded = false});

  @override
  Widget build(BuildContext context) {
    final p = partner;
    final area = p.location.split(', ').first;
    final now = hours?.nowLabel();
    final isOpen = hours?.isOpenNow() ?? false;
    final restaurant = p.primaryCategorySlug == 'restaurants';
    return _Row(
      faded: faded,
      photo: PartnerPhoto(p, iconSize: 20),
      title: capFirst(p.name),
      badges: PartnerBadges(p),
      meta: [p.primaryCategoryLabel, [if (area.isNotEmpty) area, if (p.rating != null) '★ ${p.rating!.toStringAsFixed(1).replaceAll('.', ',')}'].join(', ')],
      status: now == null
          ? null
          : Row(children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(shape: BoxShape.circle, color: isOpen ? AppTheme.action : const Color(0xFFCFCFCF)),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(now, maxLines: 2, style: TextStyle(fontSize: 13, color: faded ? _faded : AppTheme.ink)),
              ),
            ]),
      heart: FavoriteHeart(p),
      price: partnerPrice(p),
      cta: faded ? null : (restaurant ? 'Reservar' : 'Pedir'),
      onTap: () => PartnerDetailScreen.show(context, p),
    );
  }
}
