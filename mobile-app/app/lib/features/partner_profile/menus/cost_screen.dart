import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';

import '../../../core/models/models.dart';
import '../../../core/partner_app/partner_app_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/money.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/onb_kit.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/premium_kit.dart' show PillButton, StickyActionBar;
import '../../../shared/widgets/snappy_tap.dart';
import 'menu_kit.dart';

/// Um ingrediente na página do custo: o ingrediente do restaurante (o preço
/// muda em todos os menus e extras que o usam) e quanto leva por dose.
class CostLine {
  final String? ingredientId;
  final String name;
  final double unitPrice;
  final String unit; // 'kg' | 'l' | 'un'
  final double qty;
  const CostLine({this.ingredientId, required this.name, required this.unitPrice, required this.unit, required this.qty});

  double get cost => unitPrice * qty;

  CostLine copyWith({String? ingredientId, String? name, double? unitPrice, String? unit, double? qty}) => CostLine(
        ingredientId: ingredientId ?? this.ingredientId,
        name: name ?? this.name,
        unitPrice: unitPrice ?? this.unitPrice,
        unit: unit ?? this.unit,
        qty: qty ?? this.qty,
      );
}

/// O custo por dose, aos cêntimos (as contas da margem usam o que se mostra).
double costOf(List<CostLine> lines) => _cents(lines.fold(0.0, (s, l) => s + l.cost));

/// Aos cêntimos, com folga para os erros da vírgula (7,50 × 0,03 = 0,23).
double _cents(double v) => ((v * 100) + (v >= 0 ? 1e-6 : -1e-6)).round() / 100;

String _num(double v, {int digits = 2}) {
  final s = v.toStringAsFixed(digits);
  return s.contains('.') ? s.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '').replaceAll('.', ',') : s;
}

String eurosCents(double v) => euros(_cents(v), cents: true);

/// «180 g», «30 ml», «1», «1/5».
String qtyLabel(String unit, double qty) {
  switch (unit) {
    case 'kg':
      return qty < 1 ? '${_num(qty * 1000, digits: 0)} g' : '${_num(qty)} kg';
    case 'l':
      return qty < 1 ? '${_num(qty * 1000, digits: 0)} ml' : '${_num(qty)} l';
    default:
      for (final d in [2, 3, 4, 5, 6, 8, 10]) {
        if ((qty * d - (qty * d).roundToDouble()).abs() < 0.001 && qty < 1) return '${(qty * d).round()}/$d';
      }
      return _num(qty);
  }
}

/// Lê «180 g», «0,18 kg», «30 ml», «1/5», «2» na unidade do ingrediente.
double? parseQty(String unit, String text) {
  final t = text.trim().toLowerCase().replaceAll(',', '.');
  final frac = RegExp(r'^(\d+)\s*/\s*(\d+)$').firstMatch(t);
  if (frac != null) {
    final d = double.parse(frac.group(2)!);
    return d == 0 ? null : double.parse(frac.group(1)!) / d;
  }
  final m = RegExp(r'^([\d.]+)\s*([a-z]*)$').firstMatch(t);
  if (m == null) return null;
  final v = double.tryParse(m.group(1)!);
  if (v == null || v <= 0) return null;
  final u = m.group(2)!;
  if (unit == 'kg') return u == 'kg' ? v : v / 1000;
  if (unit == 'l') return u == 'l' ? v : (u == 'cl' ? v / 100 : v / 1000);
  return v;
}

String unitPriceLabel(String unit, double price) => switch (unit) {
      'kg' => '${eurosCents(price)} por kg',
      'l' => '${eurosCents(price)} por litro',
      _ => '${eurosCents(price)} cada',
    };

/// «4,54 € por dose, 71 %» para a linha «Custo (só tu vês) ›».
String costSummary(List<CostLine> lines, double price, double vatRate) {
  if (lines.isEmpty) return 'Opcional';
  final c = costOf(lines);
  final m = MarginMath.margin(price, vatRate, c);
  return '${eurosCents(c)} por dose${m == null ? '' : ', ${m.round()} %'}';
}

class CostResult {
  final List<CostLine> lines;
  final double targetMargin;
  final double? newPrice; // «Usar 20,50 €»
  const CostResult(this.lines, this.targetMargin, this.newPrice);
}

/// «Custo do menu» / «Custo do extra» (mockup 42c): o custo por dose e a
/// margem, «MARGEM QUE QUERES» com o preço sugerido e os ingredientes.
class CostScreen extends StatefulWidget {
  final String itemName;
  final bool isExtra;
  final double price;
  final double vatRate;
  final List<CostLine> lines;
  final double targetMargin;
  final List<Ingredient> ingredients;
  const CostScreen({
    super.key,
    required this.itemName,
    required this.isExtra,
    required this.price,
    required this.vatRate,
    required this.lines,
    required this.targetMargin,
    required this.ingredients,
  });
  @override
  State<CostScreen> createState() => _CostScreenState();
}

class _CostScreenState extends State<CostScreen> {
  late final List<CostLine> _lines = [...widget.lines];
  late double _target = widget.targetMargin;
  late double _price = widget.price;
  double? _newPrice;

  Future<void> _edit([int? index]) async {
    final res = await showIslandSheet<(CostLine?, bool)>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _IngredientSheet(
        line: index == null ? null : _lines[index],
        itemName: widget.itemName,
        ingredients: widget.ingredients,
        isExtra: widget.isExtra,
      ),
    );
    if (res == null) return;
    setState(() {
      if (res.$2) {
        if (index != null) _lines.removeAt(index);
      } else if (res.$1 != null) {
        index == null ? _lines.add(res.$1!) : _lines[index] = res.$1!;
        // O mesmo ingrediente noutras linhas fica com o preço novo.
        for (var i = 0; i < _lines.length; i++) {
          final l = _lines[i];
          if (res.$1!.ingredientId != null && l.ingredientId == res.$1!.ingredientId) {
            _lines[i] = l.copyWith(unitPrice: res.$1!.unitPrice, unit: res.$1!.unit, name: res.$1!.name);
          }
        }
      }
    });
  }

  Future<void> _remove(int index) async {
    final ok = await confirmDelete(context,
        title: 'Tirar ${_lines[index].name}?',
        body: 'Sai do custo ${widget.isExtra ? 'deste extra' : 'deste menu'}. O ingrediente fica nos outros que o usam.');
    if (ok && mounted) setState(() => _lines.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final cost = costOf(_lines);
    final margin = MarginMath.margin(_price, widget.vatRate, cost);
    final net = MarginMath.net(_price, widget.vatRate);
    final gain = MarginMath.gain(_price, widget.vatRate, cost);
    final suggested = MarginMath.suggestedPrice(cost, widget.vatRate, _target);
    final suggestedGain = MarginMath.gain(suggested, widget.vatRate, cost);
    return GradientScaffold(
      background: AppBackground.feed,
      body: Stack(children: [
        KitPage(
          pinnedBack: true,
          bottom: 160,
          children: [
            const KitHeader(),
            KitTitle(widget.isExtra ? 'Custo do extra' : 'Custo do menu', subtitle: '${widget.itemName}. Só tu vês.'),
            const SizedBox(height: 20),
            Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(
                child: Text('${eurosCents(cost)} por dose',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppTheme.ink, fontFeatures: [FontFeature.tabularFigures()])),
              ),
              if (margin != null && _lines.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.green100, borderRadius: BorderRadius.circular(4)),
                  child: Text('Margem ${margin.round()} %', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.green900)),
                ),
            ]),
            const SizedBox(height: 4),
            Text(
                _price <= 0
                    ? 'Escreve o preço para ver a margem.'
                    : 'Vendes a ${priceLabel(_price)} (${eurosCents(net)} sem IVA), ganhas ${eurosCents(gain)} por dose.',
                style: kMenuMeta),
            const MenuCaps('Margem que queres', top: 24, bottom: 4),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
              child: Row(children: [
                const Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Margem', style: kMenuName),
                    Text('Sem IVA, sobre o preço', style: kMenuMeta),
                  ]),
                ),
                RoundStepper(
                  value: '${_target.round()} %',
                  onMinus: _target > 5 ? () => setState(() => _target -= 5) : null,
                  onPlus: _target < 95 ? () => setState(() => _target += 5) : null,
                ),
              ]),
            ),
            if (_lines.isNotEmpty) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppTheme.green50, border: Border.all(color: AppTheme.green100), borderRadius: BorderRadius.circular(6)),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Para ${_target.round()} %, vende a ${priceLabel(suggested)}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.green900)),
                      const SizedBox(height: 2),
                      Text('Com IVA. Ganhas ${eurosCents(suggestedGain)} por dose.', style: kMenuMeta),
                    ]),
                  ),
                  const SizedBox(width: 10),
                  SolidButton(
                    'Usar ${priceLabel(suggested)}',
                    height: 32,
                    expand: false,
                    onPressed: suggested == _price
                        ? null
                        : () => setState(() {
                              _price = suggested;
                              _newPrice = suggested;
                            }),
                  ),
                ]),
              ),
            ],
            const MenuCaps('Ingredientes', top: 24, bottom: 4),
            for (final (i, l) in _lines.indexed)
              SwipeRow(
                onEdit: () => _edit(i),
                onDelete: () => _remove(i),
                child: SnappyTap(
                  onTap: () => _edit(i),
                  semanticLabel: l.name,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(l.name, style: kMenuName),
                          Text('${unitPriceLabel(l.unit, l.unitPrice)}, ${qtyLabel(l.unit, l.qty)}', style: kMenuMeta),
                        ]),
                      ),
                      Text(eurosCents(l.cost), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                      const SizedBox(width: 6),
                      const Icon(Hi.chevronRight, size: 20, color: AppTheme.inkMuted),
                    ]),
                  ),
                ),
              ),
            if (_lines.isEmpty)
              const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('Ainda sem ingredientes.', style: kMenuMeta)),
            const SizedBox(height: 14),
            Align(alignment: Alignment.centerLeft, child: LineButton('+ Juntar ingrediente', height: 36, expand: false, onPressed: () => _edit())),
            const SizedBox(height: 8),
            Text(
                'Sem IVA (${widget.vatRate.round()} %). A taxa da À Nossa! sai em cada pagamento, vês nos Ganhos. '
                'Toca num ingrediente ou desliza-o para editar ou apagar; muda em todos os menus e extras que o usam.',
                style: kMenuMeta),
          ],
        ),
        StickyActionBar(
          button: PillButton('Guardar', onPressed: () => Navigator.of(context).pop(CostResult(_lines, _target, _newPrice))),
        ),
      ]),
    );
  }
}

/// O ingrediente (42c′): nome, preço por kg / litro / un., quanto leva por
/// dose e o custo; «Tirar do menu» + «Guardar». Devolve (linha, tirar).
class _IngredientSheet extends StatefulWidget {
  final CostLine? line;
  final String itemName;
  final List<Ingredient> ingredients;
  final bool isExtra;
  const _IngredientSheet({required this.line, required this.itemName, required this.ingredients, required this.isExtra});
  @override
  State<_IngredientSheet> createState() => _IngredientSheetState();
}

class _IngredientSheetState extends State<_IngredientSheet> {
  late final _name = TextEditingController(text: widget.line?.name ?? '');
  late final _price = TextEditingController(text: widget.line == null ? '' : widget.line!.unitPrice.toStringAsFixed(2).replaceAll('.', ','));
  late final _qty = TextEditingController(text: widget.line == null ? '' : qtyLabel(widget.line!.unit, widget.line!.qty));
  late String _unit = widget.line?.unit ?? 'kg';
  bool _tried = false;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _qty.dispose();
    super.dispose();
  }

  Ingredient? get _known {
    final n = _name.text.trim().toLowerCase();
    if (n.isEmpty) return null;
    for (final i in widget.ingredients) {
      if (i.name.toLowerCase() == n) return i;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final price = parseEuros(_price.text);
    final qty = parseQty(_unit, _qty.text);
    final cost = price != null && qty != null ? price * qty : null;
    final editing = widget.line != null;
    return MenuSheetFrame(
      head: SheetHead(
        title: editing ? widget.line!.name : 'Novo ingrediente',
        subtitle: 'No ${widget.itemName}. O preço muda em todos os menus e extras que o usam.',
      ),
      children: [
        const MenuCaps('Nome', top: 8),
        OnbField(
          controller: _name,
          hint: 'Ex.: Bacalhau',
          error: _tried && _name.text.trim().isEmpty ? 'Escreve o nome.' : null,
          onChanged: (_) => setState(() {
            final k = _known;
            if (k != null && !editing) {
              _price.text = k.unitPrice.toStringAsFixed(2).replaceAll('.', ',');
              _unit = k.unit;
            }
          }),
        ),
        const SizedBox(height: 14),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const MenuCaps('Preço'),
              OnbField(
                controller: _price,
                hint: '0,00 €',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                error: _tried && price == null ? 'Escreve o preço.' : null,
                onChanged: (_) => setState(() {}),
              ),
            ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const MenuCaps('Por'),
              SplitPills(
                labels: const ['kg', 'litro', 'un.'],
                selected: const ['kg', 'l', 'un'].indexOf(_unit),
                onSelect: (i) => setState(() => _unit = const ['kg', 'l', 'un'][i]),
                height: 52,
              ),
            ]),
          ),
        ]),
        const SizedBox(height: 14),
        MenuCaps(widget.isExtra ? 'Neste extra, por dose' : 'Neste menu, por dose'),
        OnbField(
          controller: _qty,
          hint: _unit == 'kg' ? 'Ex.: 180 g' : _unit == 'l' ? 'Ex.: 30 ml' : 'Ex.: 1',
          error: _tried && qty == null ? 'Escreve quanto leva.' : null,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
          child: Row(children: [
            const Expanded(child: Text('Custo por dose', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted))),
            Text(cost == null ? '—' : eurosCents(cost), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          ]),
        ),
      ],
      bottom: Row(children: [
        if (editing) ...[
          Expanded(child: DangerOutlineButton(widget.isExtra ? 'Tirar do extra' : 'Tirar do menu', onPressed: () => Navigator.of(context).pop((null, true)))),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: SolidButton('Guardar', onPressed: () {
            setState(() => _tried = true);
            if (_name.text.trim().isEmpty || price == null || qty == null) return;
            final known = _known;
            Navigator.of(context).pop((
              CostLine(
                ingredientId: widget.line?.ingredientId ?? known?.id,
                name: _name.text.trim(),
                unitPrice: price,
                unit: _unit,
                qty: qty,
              ),
              false,
            ));
          }),
        ),
      ]),
    );
  }
}

/// Os ingredientes de um menu ou extra a partir do que está guardado.
List<CostLine> costLinesFor({String? packageId, String? extraId, required List<Ingredient> ingredients, required List<ItemIngredient> items}) => [
      for (final it in items)
        if ((packageId != null && it.packageId == packageId) || (extraId != null && it.extraId == extraId))
          for (final ing in ingredients)
            if (ing.id == it.ingredientId) CostLine(ingredientId: ing.id, name: ing.name, unitPrice: ing.unitPrice, unit: ing.unit, qty: it.qty),
    ];

/// Grava o custo: os ingredientes novos ou mudados (mudam em todos os
/// menus e extras), o que leva este e a margem que o restaurante quer.
Future<void> persistCost({
  String? packageId,
  String? extraId,
  required List<CostLine> lines,
  required double targetMargin,
  required List<Ingredient> ingredients,
}) async {
  final out = <(String, double)>[];
  final created = <String, String>{}; // nome → id dos criados agora
  for (final l in lines) {
    final known = l.ingredientId == null ? null : ingredients.where((i) => i.id == l.ingredientId).firstOrNull;
    String id;
    if (known == null) {
      final k = l.name.trim().toLowerCase();
      id = created[k] ?? await saveIngredient(name: l.name, unitPrice: l.unitPrice, unit: l.unit);
      created[k] = id;
    } else {
      id = known.id;
      if (known.name != l.name || known.unitPrice != l.unitPrice || known.unit != l.unit) {
        await saveIngredient(id: id, name: l.name, unitPrice: l.unitPrice, unit: l.unit);
      }
    }
    out.add((id, l.qty));
  }
  await replaceItemIngredients(packageId: packageId, extraId: extraId, lines: out);
  await saveItemTarget(packageId: packageId, extraId: extraId, margin: targetMargin);
}
