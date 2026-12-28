import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'snappy_tap.dart';

/// Número de uma aba ou filtro (DESIGN.md §6, 2026-11-30): círculo 20 com o
/// número 12 negrito — preto com o número branco na aba escolhida, cinzento
/// com o número preto nas outras.
class TabCount extends StatelessWidget {
  final int count;
  final bool active;

  /// Apagado («Passados» por escolher): cinzento `#F2F2F2` com o número `#A19D98`.
  final bool faint;
  const TabCount(this.count, {super.key, this.active = false, this.faint = false});

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minWidth: 20),
        height: 20,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppTheme.action : (faint ? AppTheme.inset : AppTheme.green100),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(count > 99 ? '99+' : '$count',
            style: TextStyle(
                fontSize: 12,
                height: 1,
                fontWeight: FontWeight.w700,
                color: active ? Colors.white : (faint ? const Color(0xFFA19D98) : AppTheme.green900),
                fontFeatures: const [FontFeature.tabularFigures()])),
      );
}

/// Uma aba de [LineTabs]: o nome e, se houver, o número.
class LineTab {
  final String label;
  final int count;

  /// Um traço fino «|» antes da aba (pedido 2026-12-27: Meus eventos, antes
  /// de «Passados»).
  final bool divider;

  /// Num cinzento mais claro enquanto não está escolhida («Passados»).
  final bool faint;
  const LineTab(this.label, {this.count = 0, this.divider = false, this.faint = false});
}

/// Abas com traço (DESIGN.md §6, pedido 2026-11-30, como no Shotgun): os
/// nomes 14 negrito, a escolhida preta com o traço 2,5 por baixo e as outras
/// cinzentas; uma linha fina `#E3E3E3` a toda a largura. Escolher entre
/// vistas de uma página (Reservas, Mensagens, Notificações).
///
/// Pedido 2026-12-13: cada aba fica **ao centro do seu lugar**, os lugares
/// dividem a largura por igual e **no máximo 3 estão à vista**; com mais, a
/// fila desliza na horizontal (a escolhida entra sempre à vista).
class LineTabs extends StatefulWidget {
  final List<LineTab> tabs;
  final int selected;
  final ValueChanged<int> onSelect;
  final double margin;

  /// A escolhida um pouco maior (16) e a verde, com o traço verde (pedido
  /// 2026-12-14: categorias e Empresas / Lojas dos Parceiros).
  final bool accent;

  /// Espaço entre nomes com mais de 3 abas (32 nas categorias; 20 em Meus
  /// eventos, como no mockup).
  final double gap;
  const LineTabs({super.key, required this.tabs, required this.selected, required this.onSelect, this.margin = AppTheme.screenMargin, this.accent = false, this.gap = 32});

  /// Quantas abas se veem de uma vez.
  static const maxVisible = 3;

  @override
  State<LineTabs> createState() => _LineTabsState();
}

class _LineTabsState extends State<LineTabs> {
  final _ctrl = ScrollController();

  /// Onde começa e que largura tem cada aba (com o espaço à volta), para a
  /// escolhida entrar à vista.
  List<double> _starts = const [];
  List<double> _widths = const [];
  double _view = 0;

  @override
  void didUpdateWidget(LineTabs old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _reveal(animate: true));
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal(animate: false));
  }

  void _reveal({required bool animate}) {
    final i = widget.selected;
    if (!mounted || !_ctrl.hasClients || i < 0 || i >= _starts.length) return;
    final pos = _ctrl.position;
    final start = _starts[i];
    final end = start + _widths[i];
    final viewStart = pos.pixels;
    final viewEnd = viewStart + _view;
    double? target;
    if (start < viewStart) target = start;
    if (end > viewEnd + 0.5) target = end - _view;
    if (target == null) return;
    target = target.clamp(0.0, pos.maxScrollExtent);
    if (animate && !MediaQuery.disableAnimationsOf(context)) {
      _ctrl.animateTo(target, duration: const Duration(milliseconds: 260), curve: Curves.easeOutCubic);
    } else {
      _ctrl.jumpTo(target);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  /// Largura do nome (e do contador) de uma aba, no tamanho maior que pode
  /// ter, para nada saltar ao escolher.
  double _labelWidth(BuildContext context, LineTab t) {
    final tp = TextPainter(
      text: TextSpan(
        text: t.label,
        style: TextStyle(
          fontFamily: DefaultTextStyle.of(context).style.fontFamily,
          fontSize: widget.accent ? 16 : 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final w = tp.width.ceilToDouble();
    tp.dispose();
    return w + (t.count > 0 ? 6 + 20 : 0);
  }

  // O mesmo espaço entre cada nome (pedido 2026-12-19: «os espaços entre
  // cada estão diferentes»): cada aba fica com a largura do nome e o que
  // sobra das 3 primeiras reparte-se por igual — metade de cada lado, por
  // isso entre dois nomes fica sempre o mesmo espaço. Com mais de 3, a fila
  // desliza com esse mesmo espaço.
  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
        child: LayoutBuilder(builder: (context, c) {
          final n = widget.tabs.length;
          final inner = c.maxWidth - widget.margin * 2;
          final widths = [for (final t in widget.tabs) _labelWidth(context, t)];
          final shown = n < LineTabs.maxVisible ? n : LineTabs.maxVisible;
          final used = widths.take(shown).fold<double>(0, (a, b) => a + b);
          final gap = shown == 0 ? 0.0 : ((inner - used) / shown).clamp(16.0, double.infinity);
          final starts = <double>[];
          final slots = <double>[];
          var x = 0.0;
          for (final w in widths) {
            starts.add(x);
            slots.add(w + gap);
            x += w + gap;
          }
          // Ponta da seguinte (regra 2026-12-27): com mais de 3 abas, a 1.ª
          // começa na margem 20, há sempre 32 entre cada nome e a fila vai até
          // à borda do ecrã, com a 4.ª cortada no canto direito.
          if (n > LineTabs.maxVisible) {
            final g = widget.gap;
            final pStarts = <double>[];
            final pSlots = <double>[];
            final kids = <Widget>[];
            var px = 0.0;
            for (final (i, t) in widget.tabs.indexed) {
              if (i > 0) {
                kids.add(t.divider
                    ? SizedBox(
                        width: g * 2 + 1.5,
                        child: const Center(child: SizedBox(width: 1.5, height: 18, child: ColoredBox(color: Color(0xFFCFCFCF)))))
                    : SizedBox(width: g));
                if (t.divider) px += g + 1.5;
                px += g;
              }
              pStarts.add(px);
              pSlots.add(widths[i]);
              px += widths[i];
              // A largura medida no tamanho maior: escolher (14 → 16) não
              // empurra as seguintes.
              kids.add(ConstrainedBox(
                constraints: BoxConstraints(minWidth: widths[i]),
                child: Center(widthFactor: 1, child: _Tab(tab: t, on: i == widget.selected, accent: widget.accent, onTap: () => widget.onSelect(i))),
              ));
            }
            _starts = pStarts;
            _widths = pSlots;
            _view = c.maxWidth - widget.margin;
            return SingleChildScrollView(
              controller: _ctrl,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: widget.margin),
              child: Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.center, children: kids),
            );
          }
          _starts = starts;
          _widths = slots;
          _view = inner;
          final row = Row(mainAxisSize: MainAxisSize.min, children: [
            for (final (i, t) in widget.tabs.indexed)
              SizedBox(
                width: slots[i],
                child: Center(
                  child: _Tab(tab: t, on: i == widget.selected, accent: widget.accent, onTap: () => widget.onSelect(i)),
                ),
              ),
          ]);
          if (x <= inner + 0.5) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.margin),
              child: Center(child: row),
            );
          }
          return SingleChildScrollView(
            controller: _ctrl,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: widget.margin),
            child: row,
          );
        }),
      );
}

class _Tab extends StatelessWidget {
  final LineTab tab;
  final bool on;
  final bool accent;
  final VoidCallback onTap;
  const _Tab({required this.tab, required this.on, required this.onTap, this.accent = false});

  @override
  Widget build(BuildContext context) => Semantics(
        selected: on,
        button: true,
        child: SnappyTap(
          onTap: onTap,
          // O traço da aba que sai some logo: a animar, ficava um traço
          // cinzento por baixo da anterior (pedido 2026-12-19).
          child: AnimatedContainer(
            duration: on ? const Duration(milliseconds: 180) : Duration.zero,
            padding: const EdgeInsets.symmetric(vertical: 11),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: on ? (accent ? AppTheme.action : AppTheme.ink) : Colors.transparent, width: 2.5)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 180),
                style: TextStyle(
                  fontFamily: DefaultTextStyle.of(context).style.fontFamily,
                  fontSize: on && accent ? 16 : 14,
                  fontWeight: FontWeight.w700,
                  color: on ? (accent ? AppTheme.action : AppTheme.ink) : (tab.faint ? const Color(0xFFA19D98) : AppTheme.inkMuted),
                ),
                child: Text(tab.label),
              ),
              if (tab.count > 0) ...[const SizedBox(width: 6), TabCount(tab.count, active: on, faint: tab.faint && !on)],
            ]),
          ),
        ),
      );
}

/// Título de secção grosso em maiúsculas (DESIGN.md §3, pedido 2026-11-30,
/// à maneira do Shotgun): Louis George Café negrito engrossado, letras
/// juntas. 30 no Explorar («PARA TI», «HOJE»), 22 nas outras abas
/// («ORGANIZAS», «POR LER», «HOJE» das notificações). Sem número.
class BigTitle extends StatelessWidget {
  final String text;
  final double size;
  const BigTitle(this.text, {super.key, this.size = 22});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: size,
      height: 1,
      fontWeight: FontWeight.w700,
      letterSpacing: size >= 30 ? -0.5 : -0.3,
    );
    final up = text.toUpperCase();
    // A letra não tem peso acima do negrito: o traço da mesma cor engrossa-a.
    return Stack(children: [
      Text(up,
          style: style.copyWith(
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = size >= 30 ? 1.2 : 0.9
                ..strokeJoin = StrokeJoin.round
                ..color = AppTheme.ink)),
      Text(up, style: style.copyWith(color: AppTheme.ink)),
    ]);
  }
}
