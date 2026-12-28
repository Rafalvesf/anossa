import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../core/events/external_events.dart';
import '../../core/models/models.dart';
import '../../core/partners/partner_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/hero_icons.dart';
import '../../shared/text_case.dart';
import '../../shared/widgets/dense_card.dart' show PriceBox;
import '../../shared/widgets/line_tabs.dart';
import '../../shared/widgets/map_pill_button.dart';
import '../../shared/widgets/opening_hours.dart';
import '../../shared/widgets/partner_badges.dart';
import '../../shared/widgets/press_scale.dart';
import '../../shared/widgets/search_pill.dart';
import '../../shared/widgets/snappy_tap.dart';
import '../events/screens/external_event_screen.dart' show ExternalEventPhoto, externalEventPrice;
import '../events/widgets/interest_row.dart' show InterestedTag;
import '../partners/screens/partner_detail_screen.dart';
import '../partners/widgets/partner_cards.dart' show FavoriteHeart, PartnerPhoto, partnerPrice;

/// Lisboa, quando nada tem sítio.
const _lisboa = LatLng(38.7139, -9.1394);

/// Um pino no mapa: onde fica, a foto, o nome e a linha («Portuguesa, 18 €»),
/// a categoria (para as abas) e o cartão de baixo.
class _Pin {
  final String id;
  final LatLng at;
  final String name;
  final String line;
  final String category;
  final Widget Function() photo;
  final Widget Function(BuildContext context) card;
  const _Pin({required this.id, required this.at, required this.name, required this.line, required this.category, required this.photo, required this.card});
}

/// Mapa do Explorar e dos Parceiros (mockups «Parceiros, mapa» e «Explorar,
/// mapa», 2026-12-27): em cima a seta, a pesquisa e as mesmas categorias da
/// lista; os pinos com a foto e o nome e o preço (o escolhido maior e
/// verde); em baixo o cartão pequeno do escolhido com «Ver lista» logo acima.
class PlacesMapScreen extends ConsumerStatefulWidget {
  final bool partners;
  const PlacesMapScreen({super.key, required this.partners});

  @override
  ConsumerState<PlacesMapScreen> createState() => _PlacesMapScreenState();
}

class _PlacesMapScreenState extends ConsumerState<PlacesMapScreen> {
  final _search = TextEditingController();
  final _map = MapController();
  String? _category;
  String? _selected;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<_Pin> _pins() {
    if (widget.partners) {
      final list = ref.watch(partnersProvider(null)).value ?? const <Partner>[];
      return [
        for (final p in list)
          if (p.latitude != null && p.longitude != null)
            _Pin(
              id: p.id,
              at: LatLng(p.latitude!, p.longitude!),
              name: capFirst(p.name),
              line: [p.categoryLabels.length > 1 ? p.categoryLabels[1] : p.primaryCategoryLabel, partnerPrice(p).$2].where((s) => s.isNotEmpty).join(', '),
              category: p.primaryCategoryLabel,
              photo: () => PartnerPhoto(p, iconSize: 12),
              card: (_) => _PartnerCard(p),
            ),
      ];
    }
    final list = ref.watch(externalEventsProvider).value ?? const <ExternalEvent>[];
    return [
      for (final e in list)
        if (e.latitude != null && e.longitude != null)
          _Pin(
            id: e.id,
            at: LatLng(e.latitude!, e.longitude!),
            name: e.title,
            line: e.isFree ? 'Grátis' : externalEventPrice(e).$2,
            category: e.categoryLabel,
            photo: () => ExternalEventPhoto(e, iconSize: 14),
            card: (_) => _EventCard(e),
          ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final all = _pins();
    final cats = {for (final p in all) p.category}.where((c) => c.isNotEmpty).toList()..sort();
    final q = _search.text.trim().toLowerCase();
    final pins = [
      for (final p in all)
        if ((_category == null || p.category == _category) && (q.isEmpty || '${p.name} ${p.line}'.toLowerCase().contains(q))) p,
    ];
    // O cartão de baixo está sempre à vista: abre no primeiro pino.
    final sel = pins.where((p) => p.id == _selected).firstOrNull ?? pins.firstOrNull;
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(children: [
        // Topo branco: a seta, a pesquisa e as categorias.
        Container(
          color: Colors.white,
          padding: EdgeInsets.only(top: top + 8),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, AppTheme.screenMargin, 0),
              child: Row(children: [
                SnappyTap(
                  onTap: () => context.pop(),
                  semanticLabel: 'Voltar',
                  child: const SizedBox(width: 44, height: 44, child: Icon(Hi.chevronLeft, size: 24, color: AppTheme.ink)),
                ),
                const SizedBox(width: 6),
                Expanded(child: SearchPill(controller: _search, hint: widget.partners ? 'Procurar parceiros' : 'Procurar eventos')),
              ]),
            ),
            if (cats.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: LineTabs(
                  accent: true,
                  tabs: [const LineTab('Todos'), for (final c in cats) LineTab(c)],
                  selected: _category == null ? 0 : cats.indexOf(_category!) + 1,
                  onSelect: (i) => setState(() {
                    _category = i == 0 ? null : cats[i - 1];
                    _selected = null;
                  }),
                ),
              ),
          ]),
        ),
        Expanded(
          child: Stack(children: [
            FlutterMap(
              mapController: _map,
              options: MapOptions(
                initialCenter: pins.isEmpty ? _lisboa : pins.first.at,
                initialZoom: 13,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'online.anossa.app',
                ),
                MarkerLayer(markers: [
                  for (final p in pins)
                    Marker(
                      point: p.at,
                      width: 170,
                      height: 104,
                      alignment: Alignment.topCenter,
                      child: _PinView(
                        pin: p,
                        on: p.id == sel?.id,
                        onTap: () {
                          setState(() => _selected = p.id);
                          _map.move(p.at, _map.camera.zoom);
                        },
                      ),
                    ),
                ]),
                const RichAttributionWidget(attributions: [TextSourceAttribution('OpenStreetMap')]),
              ],
            ),
            if (pins.isEmpty)
              Positioned(
                left: AppTheme.screenMargin,
                right: AppTheme.screenMargin,
                top: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.navBarShadow),
                  child: Text(
                    widget.partners ? 'Ainda não há parceiros com a morada no mapa.' : 'Ainda não há eventos com o sítio no mapa.',
                    style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted),
                  ),
                ),
              ),
            // «Ver lista» logo acima do cartão (ou do fundo).
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AnimatedOpacity(
                  opacity: 1,
                  duration: const Duration(milliseconds: 200),
                  child: MapPillButton(list: true, onTap: () => context.pop()),
                ),
                const SizedBox(height: 16),
                AnimatedSize(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  child: sel == null
                      ? SizedBox(height: bottom + 8)
                      : Container(
                          width: double.infinity,
                          padding: EdgeInsets.fromLTRB(AppTheme.screenMargin, 10, AppTheme.screenMargin, bottom + 16),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                            boxShadow: AppTheme.navBarShadow,
                          ),
                          child: Column(mainAxisSize: MainAxisSize.min, children: [
                            Container(width: 40, height: 5, decoration: BoxDecoration(color: const Color(0xFFCFCFCF), borderRadius: BorderRadius.circular(3))),
                            const SizedBox(height: 14),
                            sel.card(context),
                          ]),
                        ),
                ),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }
}

/// O pino: a foto quadrada 40 (52 o escolhido) com o aro branco 3 e, por baixo, a etiqueta
/// branca com o nome 13 negrito e a linha 11; o escolhido maior e verde.
class _PinView extends StatelessWidget {
  final _Pin pin;
  final bool on;
  final VoidCallback onTap;
  const _PinView({required this.pin, required this.on, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final size = on ? 52.0 : 40.0;
    final fg = on ? Colors.white : AppTheme.ink;
    return GestureDetector(
      onTap: onTap,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(color: on ? AppTheme.action : Colors.white, borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
          child: ClipRRect(borderRadius: BorderRadius.circular(3), child: pin.photo()),
        ),
        const SizedBox(height: 4),
        Container(
          constraints: const BoxConstraints(maxWidth: 170),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: on ? AppTheme.action : Colors.white, borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(pin.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: fg)),
            if (pin.line.isNotEmpty)
              Text(pin.line, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: on ? Colors.white : AppTheme.inkMuted)),
          ]),
        ),
      ]),
    );
  }
}

/// A linha de baixo do cartão: o preço, o coração num quadrado com contorno
/// 44 e o botão verde a ocupar o resto.
class _CardBottom extends StatelessWidget {
  final (String, String) price;
  final Widget heart;
  final String cta;
  final VoidCallback onTap;
  const _CardBottom({required this.price, required this.heart, required this.cta, required this.onTap});

  @override
  Widget build(BuildContext context) => Row(children: [
        PriceBox(price.$1, price.$2, outlined: true),
        const SizedBox(width: 12),
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(AppRadius.button),
              side: const BorderSide(color: AppTheme.ink, width: 1.5),
            ),
          ),
          // O coração dos cartões encosta à direita (−10): aqui fica ao centro.
          child: Transform.translate(offset: const Offset(-10, 0), child: heart),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: PressScale(
            child: FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(44)),
              child: Text(cta),
            ),
          ),
        ),
      ]);
}

Widget _photo76(Widget child) => Container(
      width: 76,
      height: 76,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
      child: ClipRRect(borderRadius: BorderRadius.circular(6), child: child),
    );

const _meta = TextStyle(fontSize: 13, color: AppTheme.inkMuted);

class _PartnerCard extends ConsumerWidget {
  final Partner partner;
  const _PartnerCard(this.partner);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = partner;
    final hours = ref.watch(partnerOpeningHoursProvider(p.id)).value;
    final now = hours?.nowLabel();
    final open = hours?.isOpenNow() ?? false;
    final restaurant = p.primaryCategorySlug == 'restaurants';
    void openIt() => PartnerDetailScreen.show(context, p);
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SnappyTap(
        onTap: openIt,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _photo76(PartnerPhoto(p, iconSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Flexible(child: Text(capFirst(p.name), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink))),
                const SizedBox(width: 4),
                PartnerBadges(p),
              ]),
              Text(p.categoryLabels.join(', '), maxLines: 1, overflow: TextOverflow.ellipsis, style: _meta),
              Text(p.location.split(', ').first, maxLines: 1, overflow: TextOverflow.ellipsis, style: _meta),
              if (now != null)
                Row(children: [
                  Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: open ? AppTheme.action : const Color(0xFFCFCFCF))),
                  const SizedBox(width: 6),
                  Flexible(child: Text(now, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: AppTheme.ink))),
                ]),
              if (p.rating != null)
                Text('${p.rating!.toStringAsFixed(1).replaceAll('.', ',')} (${p.reviewCount} avaliações)', style: const TextStyle(fontSize: 13, color: AppTheme.ink)),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      _CardBottom(price: partnerPrice(p), heart: FavoriteHeart(p), cta: restaurant ? 'Reservar mesa' : 'Ver perfil', onTap: openIt),
    ]);
  }
}

class _EventCard extends StatelessWidget {
  final ExternalEvent event;
  const _EventCard(this.event);

  @override
  Widget build(BuildContext context) {
    final e = event;
    void openIt() => context.push('/evento-real/${e.id}');
    final d = e.startsOn;
    const wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    const mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];
    final when = '${wd[d.weekday - 1]} ${d.day} ${mo[d.month - 1]}${(e.timeLabel ?? '').isEmpty ? '' : ' ${e.timeLabel}'}';
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SnappyTap(
        onTap: openIt,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _photo76(ExternalEventPhoto(e, iconSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
              Text(when, maxLines: 1, overflow: TextOverflow.ellipsis, style: _meta),
              Text([?e.venue, e.city].join(', '), maxLines: 1, overflow: TextOverflow.ellipsis, style: _meta),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      _CardBottom(
        price: ('ENTRADA', e.isFree ? 'Grátis' : externalEventPrice(e).$2),
        heart: InterestedTag(eventId: e.id, external: true, iconOnly: true),
        cta: 'Ver evento',
        onTap: openIt,
      ),
    ]);
  }
}
