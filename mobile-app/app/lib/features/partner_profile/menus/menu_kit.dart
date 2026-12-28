import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/money.dart';
import '../../../shared/motion.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/press_scale.dart';
import '../../../shared/widgets/snappy_tap.dart';

/// Peças repetidas dos menus, extras e secções (mockups 08, 42–44, 42c,
/// 42e; DESIGN.md «Escolhas em linhas», «Deslizar para editar ou apagar»,
/// «Apagar pergunta sempre outra vez» e «Reduzir — só com mais de um»).

const kMenuMeta = TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted, height: 1.35);
const kMenuName = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink);

/// Rótulo 12 em maiúsculas com espaçamento 2 (8 por baixo).
class MenuCaps extends StatelessWidget {
  final String text;
  final double top;
  final double bottom;
  const MenuCaps(this.text, {super.key, this.top = 0, this.bottom = 8});
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(top: top, bottom: bottom),
        child: Text(text.toUpperCase(),
            style: const TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
      );
}

/// Linha de escolha como as das Definições: nome 16 negrito, o valor 14 e
/// a seta; 56 de altura, a linha fina por baixo (e por cima com [topLine]).
class ChoiceRow extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback? onTap;
  final bool topLine;
  final bool bottomLine;
  const ChoiceRow({super.key, required this.title, required this.value, this.onTap, this.topLine = false, this.bottomLine = true});

  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap ?? () {},
        semanticLabel: '$title, $value',
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: topLine ? const BorderSide(color: AppTheme.line) : BorderSide.none,
              bottom: bottomLine ? const BorderSide(color: AppTheme.line) : BorderSide.none,
            ),
          ),
          child: Row(children: [
            Text(title, style: kMenuName),
            const SizedBox(width: 12),
            Expanded(
              child: Text(value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.inkMuted)),
            ),
            const SizedBox(width: 8),
            Icon(Hi.chevronRight, size: 20, color: onTap == null ? AppTheme.line : AppTheme.inkMuted),
          ]),
        ),
      );
}

/// Visto num quadrado 24 (várias) — verde com o visto; a meio, verde 100
/// com o traço verde 900 (só uma parte escolhida).
class CheckSquare extends StatelessWidget {
  final bool on;
  final bool partial;
  const CheckSquare({super.key, required this.on, this.partial = false});
  @override
  Widget build(BuildContext context) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: on ? AppTheme.action : (partial ? AppTheme.green100 : Colors.white),
          borderRadius: BorderRadius.circular(6),
          border: on || partial ? null : Border.all(color: AppTheme.sectionLine, width: 1.5),
        ),
        child: on
            ? const Icon(Hi.check, size: 16, color: Colors.white)
            : partial
                ? Center(child: Container(width: 12, height: 2.5, color: AppTheme.green900))
                : null,
      );
}

/// Visto num círculo 24 (só uma).
class CheckCircle extends StatelessWidget {
  final bool on;
  const CheckCircle({super.key, required this.on});
  @override
  Widget build(BuildContext context) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: on ? AppTheme.action : Colors.white,
          shape: BoxShape.circle,
          border: on ? null : Border.all(color: AppTheme.sectionLine, width: 1.5),
        ),
        child: on ? const Icon(Hi.check, size: 16, color: Colors.white) : null,
      );
}

/// Duas ou três opções fixas em pílulas 38 a dividir a largura (a escolhida verde).
class SplitPills extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;
  final double height;
  const SplitPills({super.key, required this.labels, required this.selected, required this.onSelect, this.height = 38});
  @override
  Widget build(BuildContext context) => Row(children: [
        for (final (i, l) in labels.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: SnappyTap(
              onTap: () => onSelect(i),
              semanticLabel: l,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: height,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: i == selected ? AppTheme.action : AppTheme.inset, borderRadius: BorderRadius.circular(6)),
                child: Text(l, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: i == selected ? Colors.white : AppTheme.ink)),
              ),
            ),
          ),
        ],
      ]);
}

/// «−  2 h  +» com os círculos `#F2F2F2` (44 por omissão).
class RoundStepper extends StatelessWidget {
  final String value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;
  final double size;
  const RoundStepper({super.key, required this.value, this.onMinus, this.onPlus, this.size = 44});
  @override
  Widget build(BuildContext context) {
    Widget round(String t, String label, VoidCallback? f) => SnappyTap(
          onTap: f ?? () {},
          semanticLabel: label,
          child: Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppTheme.inset, shape: BoxShape.circle),
            child: Text(t, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: f == null ? AppTheme.sectionLine : AppTheme.ink)),
          ),
        );
    return Row(mainAxisSize: MainAxisSize.min, children: [
      round('−', 'Menos', onMinus),
      SizedBox(
        width: 72,
        child: Text(value,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.ink, fontFeatures: [FontFeature.tabularFigures()])),
      ),
      round('+', 'Mais', onPlus),
    ]);
  }
}

/// Botão com contorno vermelho escuro (apagar, tirar).
class DangerOutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  const DangerOutlineButton(this.label, {super.key, this.onPressed, this.height = 52});
  @override
  Widget build(BuildContext context) => PressScale(
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size.fromHeight(height),
            foregroundColor: AppTheme.urgentText,
            side: const BorderSide(color: AppTheme.urgentText, width: 1.5),
            shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadius.button))),
            textStyle: TextStyle(fontSize: height >= 52 ? 15 : 14, fontWeight: FontWeight.w700),
          ),
          child: Text(label),
        ),
      );
}

/// Botão cheio (verde, ou vermelho escuro com [danger]).
class SolidButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool danger;
  final double height;
  final bool expand;
  const SolidButton(this.label, {super.key, this.onPressed, this.danger = false, this.height = 52, this.expand = true});
  @override
  Widget build(BuildContext context) => PressScale(
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            minimumSize: expand ? Size.fromHeight(height) : Size(0, height),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            backgroundColor: danger ? AppTheme.urgentText : AppTheme.action,
            foregroundColor: Colors.white,
            shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadius.button))),
            textStyle: TextStyle(fontSize: height >= 52 ? 15 : 13, fontWeight: FontWeight.w700),
            padding: const EdgeInsets.symmetric(horizontal: 14),
          ),
          child: Text(label),
        ),
      );
}

/// Botão com a linha preta (contorno), [height] 32 a 52.
class LineButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final bool expand;
  const LineButton(this.label, {super.key, this.onPressed, this.height = 44, this.expand = true});
  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onPressed ?? () {},
        semanticLabel: label,
        child: Container(
          height: height,
          width: expand ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedSuperellipseBorder(
              borderRadius: const BorderRadius.all(Radius.circular(AppRadius.button)),
              side: BorderSide(color: onPressed == null ? AppTheme.sectionLine : AppTheme.ink, width: 1.5),
            ),
          ),
          // Sem expandir, fica da largura do texto (também dentro de um Align).
          child: Center(
            widthFactor: expand ? null : 1,
            child: Text(label,
                style: TextStyle(fontSize: height >= 44 ? 14 : 13, fontWeight: FontWeight.w700, color: onPressed == null ? AppTheme.inkMuted : AppTheme.ink)),
          ),
        ),
      );
}

/// «+ Nova parte», «+ Nova secção»: o «+» e o nome 16 negrito, sem caixa.
class PlusRow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double indent;
  final bool bottomLine;
  const PlusRow(this.label, {super.key, required this.onTap, this.indent = 0, this.bottomLine = false});
  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap,
        semanticLabel: label,
        child: Container(
          padding: EdgeInsets.fromLTRB(indent, 14, 0, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            border: bottomLine ? const Border(bottom: BorderSide(color: AppTheme.line)) : null,
          ),
          child: Row(children: [
            const Icon(Hi.plus, size: 20, color: AppTheme.ink),
            const SizedBox(width: 12),
            Text(label, style: kMenuName),
          ]),
        ),
      );
}

/// Cabeça dos popups: (voltar) título 22 + (ação verde 14 à direita) e o subtítulo 13.
class SheetHead extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final String? action;
  final VoidCallback? onAction;
  const SheetHead({super.key, required this.title, this.subtitle, this.onBack, this.action, this.onAction});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          if (onBack != null) ...[
            SnappyTap(
              onTap: onBack!,
              semanticLabel: 'Voltar',
              child: const SizedBox(width: 32, height: 44, child: Align(alignment: Alignment.centerLeft, child: Icon(Hi.chevronLeft, size: 24, color: AppTheme.ink))),
            ),
            const SizedBox(width: 4),
          ],
          Expanded(child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.ink))),
          if (action != null)
            SnappyTap(
              onTap: onAction ?? () {},
              semanticLabel: action!,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(action!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.action)),
              ),
            ),
        ]),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!, style: kMenuMeta),
        ],
      ]);
}

/// O interior de um popup destes: 20 dos lados, a cabeça, a lista que corre
/// e os botões em baixo.
class MenuSheetFrame extends StatelessWidget {
  final Widget head;
  final List<Widget> children;
  final Widget? bottom;

  /// Nome do passo: ao voltar a ele, a lista fica onde estava (nunca no topo).
  final String? storageKey;
  const MenuSheetFrame({super.key, required this.head, required this.children, this.bottom, this.storageKey});
  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 16 + MediaQuery.viewInsetsOf(context).bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            head,
            const SizedBox(height: 12),
            Flexible(
              child: SingleChildScrollView(
                key: storageKey == null ? null : PageStorageKey<String>('menu-sheet-$storageKey'),
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
              ),
            ),
            if (bottom != null) ...[const SizedBox(height: 16), bottom!],
          ]),
        ),
      );
}

/// Seta ⌃ / ⌄ para reduzir uma lista (só com mais de um elemento).
class CollapseCaret extends StatelessWidget {
  final bool open;
  final VoidCallback onTap;
  const CollapseCaret({super.key, required this.open, required this.onTap});
  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap,
        semanticLabel: open ? 'Reduzir' : 'Abrir',
        child: SizedBox(width: 44, height: 44, child: Icon(open ? Hi.chevronUp : Hi.chevronDown, size: 22, color: AppTheme.ink)),
      );
}

/// Linha que se desliza para a esquerda e mostra o lápis (editar) e, se
/// [onDelete], o caixote (apagar) — dois quadrados 60, cantos 6, 6 entre
/// eles, a altura da linha menos 6 em cima e em baixo.
class SwipeRow extends StatefulWidget {
  final Widget child;
  final VoidCallback onEdit;
  final VoidCallback? onDelete;
  const SwipeRow({super.key, required this.child, required this.onEdit, this.onDelete});
  @override
  State<SwipeRow> createState() => _SwipeRowState();
}

class _SwipeRowState extends State<SwipeRow> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 220));
  double get _open => widget.onDelete == null ? 66 : 132;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _settle(double velocity) {
    final toOpen = velocity < -300 || (velocity <= 300 && _c.value > 0.5);
    if (reduceMotion(context)) {
      _c.value = toOpen ? 1 : 0;
    } else {
      _c.animateTo(toOpen ? 1 : 0, curve: Curves.easeOut);
    }
  }

  void _close() => reduceMotion(context) ? _c.value = 0 : _c.animateTo(0, curve: Curves.easeOut);

  @override
  Widget build(BuildContext context) {
    Widget square(IconData icon, Color bg, Color fg, String label, VoidCallback f) => SnappyTap(
          onTap: () {
            _close();
            f();
          },
          semanticLabel: label,
          child: Container(
            width: 60,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
            child: Icon(icon, size: 22, color: fg),
          ),
        );
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragUpdate: (d) => _c.value = (_c.value - d.delta.dx / _open).clamp(0.0, 1.0),
      onHorizontalDragEnd: (d) => _settle(d.primaryVelocity ?? 0),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) => Stack(children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.centerRight,
              child: Opacity(
                opacity: _c.value.clamp(0.0, 1.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    square(Hi.pencil, AppTheme.inset, AppTheme.ink, 'Editar', widget.onEdit),
                    if (widget.onDelete != null) ...[
                      const SizedBox(width: 6),
                      square(Hi.trash, AppTheme.urgentText, Colors.white, 'Apagar', widget.onDelete!),
                    ],
                  ]),
                ),
              ),
            ),
          ),
          Padding(padding: EdgeInsets.only(right: _c.value * _open), child: child),
        ]),
        child: widget.child,
      ),
    );
  }
}

/// «Apagar o Menu Tasca?» (mockup 42e): o que acontece numa caixa
/// `#F2F2F2` e «Manter» + «Apagar». Devolve `true` para apagar.
Future<bool> confirmDelete(BuildContext context, {required String title, required String body, List<(String, String)> rows = const []}) async {
  final ok = await showIslandSheet<bool>(
    context: context,
    builder: (sheet) => MenuSheetFrame(
      head: SheetHead(title: title, subtitle: body),
      children: [
        if (rows.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
            child: Column(children: [
              for (final (i, (l, v)) in rows.indexed)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(border: i == rows.length - 1 ? null : const Border(bottom: BorderSide(color: AppTheme.sectionLine))),
                  child: Row(children: [
                    Expanded(child: Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted))),
                    const SizedBox(width: 12),
                    Flexible(child: Text(v, textAlign: TextAlign.right, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink))),
                  ]),
                ),
            ]),
          ),
      ],
      bottom: Row(children: [
        Expanded(child: LineButton('Manter', height: 52, onPressed: () => Navigator.of(sheet).pop(false))),
        const SizedBox(width: 12),
        Expanded(child: SolidButton('Apagar', danger: true, onPressed: () => Navigator.of(sheet).pop(true))),
      ]),
    ),
  );
  return ok == true;
}

/// Junta nomes: «Pão, vinho e café».
String joinNames(List<String> names) {
  final n = [for (final x in names) if (x.trim().isNotEmpty) x.trim()];
  if (n.isEmpty) return '';
  if (n.length == 1) return n.first;
  return '${n.sublist(0, n.length - 1).join(', ')} e ${n.last}';
}

/// Lê um preço escrito («18», «18,50 €»).
double? parseEuros(String s) => double.tryParse(s.trim().replaceAll('€', '').replaceAll(' ', '').replaceAll(',', '.'));

/// Preço para escrever numa caixa: «18» ou «2,50».
String eurosField(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2).replaceAll('.', ',');

/// Preço a mostrar: «12 €» ou «2,50 €».
String priceLabel(double v) => (v - v.roundToDouble()).abs() < 0.005 ? euros(v) : euros(v, cents: true);
