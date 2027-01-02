import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'top_fade.dart';

import '../../core/event/date_format_pt.dart';
import '../../core/theme/app_theme.dart';
import '../hero_icons.dart';
import 'count_badge.dart';
import 'line_tabs.dart';
import 'scroll_aware_back_button.dart' show SafeScrollOffset;
import 'snappy_tap.dart';

/// O que o topo preso mostra (organizador e convidado).
class DashLockedData {
  /// Foto quadrada 52 (a capa do evento) ou as iniciais.
  final Widget thumb;
  final String title;
  final String meta;
  final DateTime? date;

  /// «Sexta, 20:30».
  final String when;

  /// «Faltam 14 dias, 6 vão».
  final String line2;
  final String? button;
  final VoidCallback? onButton;
  const DashLockedData({
    required this.thumb,
    required this.title,
    required this.meta,
    required this.date,
    required this.when,
    required this.line2,
    this.button,
    this.onButton,
  });
}

/// Um ícone à direita do topo preso (preto 24, sem círculo).
class DashLockedAction {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int count;
  const DashLockedAction(this.icon, this.label, this.onTap, {this.count = 0});
}

/// O que o painel do organizador partilha com o topo preso (as abas e o
/// resumo vivem dentro do corpo do painel).
class DashLockedBridge {
  final data = ValueNotifier<DashLockedData?>(null);
  final tabs = ValueNotifier<List<LineTab>>(const []);
  final selected = ValueNotifier<int>(0);

  /// Pedido de troca de aba vindo das abas presas.
  final select = ValueNotifier<int?>(null);

  /// As abas verdadeiras (para saber quando chegam ao topo).
  final tabsKey = GlobalKey();

  /// O cartão do topo verdadeiro (a caixa do dia monta-se a partir dele).
  final cardKey = GlobalKey();

  void dispose() {
    data.dispose();
    tabs.dispose();
    selected.dispose();
    select.dispose();
  }
}

/// Topo preso dos painéis (pedido do Rafael, 2026-12-26, mockup «Animação a
/// descer e a subir»; DESIGN.md §0 «Descer e barra presa no topo»): ao
/// descer, a capa passa e o topo fica branco e preso — à direita da seta, a
/// capa quadrada 52 (cantos 6), o título 16 (com reticências antes dos
/// ícones) e a meta 13, os ícones pretos 24; por baixo, a caixa do dia
/// (quadrado verde 40, «Sexta, 20:30» 16 e «Faltam N dias, N vão» 13, e o
/// botão); depois as abas presas e o esbatido por cima da lista. Acompanha o
/// dedo: aparece a subir e a crescer até ao sítio, e volta ao subir. Com
/// «reduzir movimento» troca sem animação.
class DashLockedTop extends StatelessWidget {
  final ScrollController scroll;

  /// O scroll (px) em que a capa acabou de passar por baixo da barra.
  final double collapseAt;
  final DashLockedData data;
  final List<DashLockedAction> actions;

  /// Seta de voltar dentro da barra (quando a página não tem a seta fixa).
  final VoidCallback? onBack;

  /// Abas presas por baixo (só o organizador as tem).
  final List<LineTab> tabs;
  final int selected;
  final ValueChanged<int>? onSelect;
  final GlobalKey? tabsKey;

  /// O cartão do topo verdadeiro (DashTopCard). Com ele, a caixa do dia
  /// monta-se a partir do cartão: o topo do cartão prende-se por baixo da
  /// barra e o fundo acompanha o dedo até ficar com 56 (mockup «Animação a
  /// descer e a subir»), sem aparecer por cima dele a fazer sombra dupla.
  final GlobalKey? cardKey;

  const DashLockedTop({
    super.key,
    required this.scroll,
    required this.collapseAt,
    required this.data,
    this.actions = const [],
    this.onBack,
    this.tabs = const [],
    this.selected = 0,
    this.onSelect,
    this.tabsKey,
    this.cardKey,
  });

  static const _range = 110.0;
  static const _weekdays = ['Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado', 'Domingo'];

  /// «Sexta, 20:30» a partir do dia e da hora.
  static String whenLine(DateTime? d, String? time) =>
      d == null ? 'Data por anunciar' : [_weekdays[d.weekday - 1], if (time?.isNotEmpty == true) time!].join(', ');

  static Rect? _rect(GlobalKey? key) {
    final box = key?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    try {
      return box.localToGlobal(Offset.zero) & box.size;
    } catch (_) {
      return null;
    }
  }

  double? _tabsTop() {
    final box = tabsKey?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    try {
      return box.localToGlobal(Offset.zero).dy;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final reduce = MediaQuery.of(context).disableAnimations;
    return AnimatedBuilder(
      animation: scroll,
      builder: (context, _) {
        final card = _rect(cardKey);
        if (card != null) return _morph(context, card, topPad, reduce);
        final y = scroll.safeOffset;
        var t = ((y - (collapseAt - _range)) / _range).clamp(0.0, 1.0).toDouble();
        if (reduce) t = t > 0.5 ? 1 : 0;
        if (t <= 0) return const SizedBox.shrink();
        final e = Curves.easeOutCubic.transform(t);
        final barH = topPad + 8 + 52 + 12 + 56 + 12;
        final realTabs = _tabsTop();
        final pinTabs = tabs.isNotEmpty && t >= 1 && realTabs != null && realTabs <= barH;
        return IgnorePointer(
          ignoring: t < 1,
          child: Opacity(
            opacity: e,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              ColoredBox(
                color: Colors.white,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(onBack != null ? 8 : 16 + 44 + 4, topPad + 8, 8, 0),
                    child: SizedBox(
                      height: 52,
                      child: Row(children: [
                        if (onBack != null) ...[
                          SnappyTap(
                            onTap: onBack,
                            semanticLabel: 'Voltar',
                            child: const SizedBox(width: 44, height: 44, child: Icon(Hi.chevronLeft, size: 24, color: AppTheme.ink)),
                          ),
                          const SizedBox(width: 4),
                        ],
                        // A capa sobe e encolhe até ao lado da seta.
                        Transform.scale(
                          scale: lerpDouble(1.4, 1, e),
                          alignment: Alignment.centerLeft,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: SizedBox(width: 52, height: 52, child: data.thumb),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Transform.translate(
                            offset: Offset(0, lerpDouble(20, 0, e)!),
                            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(data.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                              if (data.meta.isNotEmpty)
                                Text(data.meta,
                                    maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                            ]),
                          ),
                        ),
                        for (final a in actions)
                          WithCount(
                            count: a.count,
                            child: SnappyTap(
                              onTap: a.onTap,
                              semanticLabel: a.label,
                              child: SizedBox(width: 44, height: 44, child: Icon(a.icon, size: 24, color: AppTheme.ink)),
                            ),
                          ),
                      ]),
                    ),
                  ),
                  // A caixa do dia monta-se a partir do cartão do topo.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppTheme.screenMargin, 12, AppTheme.screenMargin, 12),
                    child: Transform.translate(
                      offset: Offset(0, lerpDouble(40, 0, e)!),
                      child: _DayBox(data: data),
                    ),
                  ),
                ]),
              ),
              if (pinTabs) ...[
                ColoredBox(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: LineTabs(tabs: tabs, selected: selected, onSelect: (i) => onSelect?.call(i)),
                  ),
                ),
                // O esbatido por cima da lista que passa por baixo das abas.
                const IgnorePointer(
                  child: SizedBox(
                    height: 40,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.white, Color(0xE6FFFFFF), Color(0x00FFFFFF)],
                          stops: [0, 0.35, 1],
                        ),
                      ),
                    ),
                  ),
                ),
              ] else ...[
                const Divider(height: 1, thickness: 1, color: AppTheme.line),
                // Também sem abas, o esbatido por baixo (2026-12-27).
                const TopFade(),
              ],
            ]),
          ),
        );
      },
    );
  }
}

extension _Morph on DashLockedTop {
  Widget _header(double e) => Padding(
        padding: EdgeInsets.fromLTRB(onBack != null ? 8 : 16 + 44 + 4, 8, 8, 0),
        child: SizedBox(
          height: 52,
          child: Row(children: [
            if (onBack != null) ...[
              SnappyTap(
                onTap: onBack,
                semanticLabel: 'Voltar',
                child: const SizedBox(width: 44, height: 44, child: Icon(Hi.chevronLeft, size: 24, color: AppTheme.ink)),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Opacity(
                opacity: e,
                child: Transform.translate(
                  offset: Offset(0, lerpDouble(16, 0, e)!),
                  child: Row(children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: SizedBox(width: 52, height: 52, child: data.thumb),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(data.title,
                            maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                        if (data.meta.isNotEmpty)
                          Text(data.meta, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
            for (final a in actions)
              Opacity(
                opacity: e,
                child: WithCount(
                  count: a.count,
                  child: SnappyTap(
                    onTap: a.onTap,
                    semanticLabel: a.label,
                    child: SizedBox(width: 44, height: 44, child: Icon(a.icon, size: 24, color: AppTheme.ink)),
                  ),
                ),
              ),
          ]),
        ),
      );

  /// A caixa monta-se a partir do cartão verdadeiro: até o cartão chegar à
  /// barra, só a barra branca aparece (a capa passa por baixo dela); depois
  /// o topo do cartão fica preso e o fundo sobe com o dedo até aos 56 — o
  /// cartão verdadeiro vê-se por dentro e a caixa do dia aparece por cima
  /// dele, sem duas caixas ao mesmo tempo. Ao subir, desfaz-se igual.
  Widget _morph(BuildContext context, Rect card, double topPad, bool reduce) {
    const boxH = 56.0;
    final target = topPad + 8 + 52 + 12;
    // A barra aparece enquanto o cartão sobe até lá: 0 com a página no topo
    // (sem nada por cima da capa), 1 quando o cartão chega à barra.
    final y = scroll.safeOffset;
    final startDist = (card.top - target + y).clamp(1.0, double.infinity).toDouble();
    var e = y <= 0 ? 0.0 : (y / startDist).clamp(0.0, 1.0).toDouble();
    // A primeira metade do caminho fica só a capa.
    e = ((e - 0.4) / 0.6).clamp(0.0, 1.0).toDouble();
    final d = (target - card.top).clamp(0.0, double.infinity).toDouble();
    final span = (card.height - boxH).clamp(1.0, double.infinity).toDouble();
    var p = (d / span).clamp(0.0, 1.0).toDouble();
    if (reduce) {
      e = e > 0.5 ? 1 : 0;
      p = p > 0.5 ? 1 : 0;
    }
    if (e <= 0) return const SizedBox.shrink();
    final h = card.top >= target ? null : (reduce ? (p >= 1 ? boxH : card.height) : (card.height - d).clamp(boxH, card.height).toDouble());
    final locked = h != null && p >= 1;
    final realTabs = _tabsTop();
    final barBottom = target + boxH + 12;
    final pinTabs = tabs.isNotEmpty && locked && realTabs != null && realTabs <= barBottom;
    final band = ColoredBox(
      color: Colors.white.withValues(alpha: Curves.easeOut.transform(e)),
      child: Padding(padding: EdgeInsets.only(top: topPad), child: SizedBox(height: 8 + 52 + 12, child: Align(alignment: Alignment.topCenter, child: _header(Curves.easeOutCubic.transform(e))))),
    );
    return IgnorePointer(
      ignoring: e < 1,
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        band,
        if (h != null) ...[
          // A caixa: prende-se no sítio do cartão, já com a caixa do dia em
          // cima, e encolhe com o dedo até aos 56 (sem imagens por cima umas
          // das outras).
          ColoredBox(
            color: Colors.white,
            child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.screenMargin),
            child: SizedBox(
              height: h,
              child: Stack(clipBehavior: Clip.none, children: [
                // Por cima do cartão, o branco da barra continua por fora dele
                // (sem ele a lista passava entre a barra e a caixa).
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppTheme.line),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: boxH,
                  child: _DayBox(data: data, bare: true),
                ),
              ]),
            ),
          ),
          ),
          const ColoredBox(color: Colors.white, child: SizedBox(height: 12)),
          if (pinTabs) ...[
            ColoredBox(
              color: Colors.white,
              child: LineTabs(tabs: tabs, selected: selected, onSelect: (i) => onSelect?.call(i)),
            ),
            const IgnorePointer(child: TopFade()),
          ] else if (locked) ...[
            const Divider(height: 1, thickness: 1, color: AppTheme.line),
            const TopFade(),
          ],
        ],
      ]),
    );
  }
}

/// A caixa do dia: quadrado verde 40 (mês + dia), «Sexta, 20:30» 16 e
/// «Faltam N dias, N vão» 13, e o botão com contorno.
class _DayBox extends StatelessWidget {
  final DashLockedData data;

  /// Sem o fundo e a linha (quando a caixa à volta já os desenha).
  final bool bare;
  const _DayBox({required this.data, this.bare = false});

  @override
  Widget build(BuildContext context) {
    final d = data.date;
    return Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: bare
            ? null
            : BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppTheme.line),
              ),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: AppTheme.action, borderRadius: BorderRadius.circular(6)),
            alignment: Alignment.center,
            child: d == null
                ? const Icon(Hi.calendar, size: 20, color: Colors.white)
                : Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(monthNamesPt[d.month - 1].substring(0, 3).toUpperCase(),
                        style: const TextStyle(fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.w700, color: Colors.white)),
                    Text('${d.day}',
                        style: const TextStyle(
                            fontSize: 16, height: 1, fontWeight: FontWeight.w700, color: Colors.white, fontFeatures: [FontFeature.tabularFigures()])),
                  ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(data.when, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
              Text(data.line2, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
            ]),
          ),
          if (data.button != null && data.onButton != null) ...[
            const SizedBox(width: 8),
            SnappyTap(
              onTap: data.onButton,
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.circular(6),
                    side: const BorderSide(color: AppTheme.ink, width: 1.5),
                  ),
                ),
                child: Text(data.button!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.ink)),
              ),
            ),
          ],
        ]),
    );
  }
}
