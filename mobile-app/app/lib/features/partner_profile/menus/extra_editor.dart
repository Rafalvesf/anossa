import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/models.dart';
import '../../../core/partner_app/partner_app_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/onb_kit.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/premium_kit.dart' show PillButton, StickyActionBar;
import '../../../shared/widgets/snappy_tap.dart';
import '../screens/partner_pricing_screen.dart' show ItemPhotoPicker;
import 'cost_screen.dart';
import 'menu_kit.dart';
import 'section_sheets.dart';

/// Abre «Novo extra» / o extra (44) e devolve o id quando se guarda.
/// [section]: onde começa um extra novo ('b:drinks' ou 'g:<id>').
Future<String?> openExtraEditor(BuildContext context, WidgetRef ref, {ServiceExtra? extra, String? section}) =>
    Navigator.of(context).push<String>(MaterialPageRoute(builder: (_) => ExtraEditorScreen(extra: extra, section: section)));

/// O extra em página (mockup 44): a foto, o nome, o preço (meia largura, 20
/// negrito) e as escolhas em linhas — «Secção ›» (44a), «Vem incluído em ›»
/// (44b), «Só nos menus de grupo ›» (44c) e «Custo (só tu vês) ›».
class ExtraEditorScreen extends ConsumerStatefulWidget {
  final ServiceExtra? extra;
  final String? section;
  const ExtraEditorScreen({super.key, this.extra, this.section});
  @override
  ConsumerState<ExtraEditorScreen> createState() => _ExtraEditorScreenState();
}

class _ExtraEditorScreenState extends ConsumerState<ExtraEditorScreen> {
  ServiceExtra? get _e => widget.extra;
  bool get _editing => _e != null;

  late final _name = TextEditingController(text: _e?.name ?? '');
  late final _price = TextEditingController(text: _e == null ? '' : eurosField(_e!.price));
  late String? _image = _e?.imageUrl;
  late String? _drinkKind = _e?.drinkKind;
  List<ExtraPlacement> _places = [];
  List<PackageLink> _inc = [];
  List<PackageLink> _grp = [];
  List<CostLine> _cost = [];
  double _target = 70;
  bool _costChanged = false;
  bool _loaded = false;
  bool _loadFailed = false;
  bool _tried = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (!_editing && widget.section != null) _places = [placementOfKey(widget.section!)];
    if (_editing) {
      Future.microtask(_load);
    } else {
      _loaded = true;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  /// Lê onde está, os menus que o incluem e o custo (só ao editar). Até
  /// chegarem, o «Guardar» fica apagado.
  Future<void> _load() async {
    try {
      final layout = await ref.read(partnerExtraLayoutProvider.future);
      final links = await ref.read(partnerPackageLinksProvider.future);
      final ingredients = await ref.read(partnerIngredientsProvider.future);
      final items = await ref.read(partnerItemIngredientsProvider.future);
      final targets = await ref.read(partnerItemTargetsProvider.future);
      if (!mounted) return;
      setState(() {
        _places = layout.placementsOf(_e!.id);
        _inc = [for (final l in links) if (l.extraId == _e!.id && l.relation == 'includes') l];
        _grp = [for (final l in links) if (l.extraId == _e!.id && l.relation == 'group_includes') l];
        _cost = costLinesFor(extraId: _e!.id, ingredients: ingredients, items: items);
        _target = targets[_e!.id] ?? 70;
        _loaded = true;
        _loadFailed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  String _menusValue(List<PackageLink> links, List<ServicePackage> packages, {required String empty}) {
    final names = [for (final l in links) for (final p in packages) if (p.id == l.packageId) p.name];
    if (names.isEmpty) return empty;
    return names.length == 1 ? names.first : '${names.length} menus';
  }

  bool get _isDrink => ref.read(partnerExtraLayoutProvider).value?.inDrinks(_places) ?? false;

  /// O IVA (só para a margem): a taxa normal nas bebidas com álcool e nos
  /// refrigerantes, a intermédia no resto; a região sai do código postal.
  double get _vat => restaurantVat(ref.read(partnerVatRegionProvider).value ?? 'continente', full: _isDrink && _fullKind);

  bool get _fullKind => _drinkKind == 'alcohol' || _drinkKind == 'soft';

  /// «Que bebida é?» (mockup 44d): obrigatório nas Bebidas, para a margem
  /// sair com o IVA certo. Vem já sugerido pelo nome; o restaurante confirma.
  Future<void> _pickDrinkKind() async {
    final region = ref.read(partnerVatRegionProvider).value ?? 'continente';
    final r = await showIslandSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _DrinkKindSheet(
        name: _name.text.trim(),
        selected: _drinkKind ?? suggestDrinkKind(_name.text),
        normal: restaurantVat(region, full: true).round(),
        reduced: restaurantVat(region).round(),
      ),
    );
    if (r != null && mounted) setState(() => _drinkKind = r);
  }

  Future<void> _pickSection() async {
    final r = await showSectionPicker(context, selected: _places);
    if (r != null && mounted) setState(() => _places = r);
  }

  Future<void> _pickMenus({required bool group}) async {
    final packages = ref.read(partnerPricingProvider).value?.packages ?? const <ServicePackage>[];
    final threshold = ref.read(partnerGroupThresholdProvider).value ?? 9;
    final list = group ? [for (final p in packages) if (p.isGroup) p] : packages;
    final r = await showIslandSheet<List<PackageLink>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _MenusSheet(
        title: group ? 'Só nos menus de grupo' : 'Vem incluído em',
        subtitle: group
            ? 'Os grupos com esses menus têm-no incluído. Os outros pagam à parte. Escolhe quanto vem incluído.'
            : 'Nesses menus não se paga à parte. Escolhe um ou mais e quanto vem incluído.',
        packages: list,
        threshold: threshold,
        group: group,
        selected: group ? _grp : _inc,
      ),
    );
    if (r != null && mounted) setState(() => group ? _grp = r : _inc = r);
  }

  Future<void> _editCost() async {
    final ingredients = ref.read(partnerIngredientsProvider).value ?? const <Ingredient>[];
    final name = _name.text.trim().isEmpty ? 'Este extra' : _name.text.trim();
    final res = await Navigator.of(context).push<CostResult>(MaterialPageRoute(
      builder: (_) => CostScreen(
        itemName: name,
        isExtra: true,
        price: parseEuros(_price.text) ?? 0,
        vatRate: _vat,
        lines: _cost,
        targetMargin: _target,
        ingredients: ingredients,
      ),
    ));
    if (res == null || !mounted) return;
    setState(() {
      _cost = res.lines;
      _target = res.targetMargin;
      _costChanged = true;
      if (res.newPrice != null) _price.text = eurosField(res.newPrice!);
    });
  }

  void _invalidate() {
    ref.invalidate(partnerOwnExtrasProvider);
    ref.invalidate(partnerExtraPlacementsProvider);
    ref.invalidate(partnerPackageLinksProvider);
    ref.invalidate(partnerIngredientsProvider);
    ref.invalidate(partnerItemIngredientsProvider);
    ref.invalidate(partnerItemTargetsProvider);
  }

  Future<void> _delete() async {
    final ok = await confirmDelete(
      context,
      title: 'Apagar ${_e!.name}?',
      body: 'Deixa de aparecer na tua página e às mesas. Não dá para voltar atrás.',
      rows: const [('Reservas com este extra', 'Ficam como estão'), ('Menus que o incluem', 'Deixam de o ter')],
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await removeServiceExtra(_e!.id);
      _invalidate();
      if (mounted) Navigator.of(context).pop(_e!.id);
    } catch (_) {
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível apagar. Tenta novamente.')));
      }
    }
  }

  Future<void> _save() async {
    if (!_loaded) return;
    setState(() => _tried = true);
    final price = parseEuros(_price.text);
    final drinks = ref.read(partnerExtraLayoutProvider).value?.inDrinks(_places) ?? false;
    if (_name.text.trim().isEmpty || price == null || _places.isEmpty || (drinks && _drinkKind == null)) return;
    setState(() => _busy = true);
    try {
      final layout = await ref.read(partnerExtraLayoutProvider.future);
      final id = await saveExtra(
        id: _e?.id,
        name: _name.text.trim(),
        price: price,
        legacySection: layout.legacySection(_places),
        imageUrl: _image,
        vatRate: _vat,
        drinkKind: layout.inDrinks(_places) ? _drinkKind : null,
        position: _e?.position ?? layout.extras.length,
      );
      await setExtraPlacements(id, [for (final p in _places) ExtraPlacement(extraId: id, base: p.base, groupId: p.groupId)]);
      await setExtraLinks(id, 'includes', _inc);
      await setExtraLinks(id, 'group_includes', _grp);
      if (_costChanged) {
        await persistCost(
          extraId: id,
          lines: _cost,
          targetMargin: _target,
          ingredients: ref.read(partnerIngredientsProvider).value ?? const [],
        );
      }
      _invalidate();
      if (mounted) Navigator.of(context).pop(id);
    } catch (_) {
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível guardar. Tenta novamente.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final layout = ref.watch(partnerExtraLayoutProvider).value;
    final region = ref.watch(partnerVatRegionProvider).value ?? 'continente';
    final packages = ref.watch(partnerPricingProvider).value?.packages ?? const <ServicePackage>[];
    final price = parseEuros(_price.text);
    const red = Color(0xFFC8553D);
    final sectionValue = _places.isEmpty || layout == null ? 'Escolher' : _places.map(layout.placementLabel).join(', ');
    return GradientScaffold(
      background: AppBackground.feed,
      body: Stack(children: [
        KitPage(
          pinnedBack: true,
          bottom: 170,
          children: [
            const KitHeader(),
            KitTitle(_editing ? _e!.name : 'Novo extra',
                subtitle: _editing ? 'As mudanças aparecem logo na tua página.' : 'Aparece aos clientes depois de escolherem os menus.'),
            const SizedBox(height: 20),
            ItemPhotoPicker(
              url: _image,
              label: _image == null ? 'Juntar foto' : 'Mudar foto',
              sub: _image == null ? 'Opcional' : null,
              onChanged: (u) => setState(() => _image = u),
            ),
            const SizedBox(height: 18),
            const MenuCaps('Nome'),
            OnbField(
              controller: _name,
              maxLength: 40,
              hint: 'Ex.: Jarro de sangria',
              error: _tried && _name.text.trim().isEmpty ? 'Dá um nome ao extra.' : null,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            const MenuCaps('Preço'),
            FractionallySizedBox(
              widthFactor: 0.5,
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(right: 6),
                child: OnbField(
                  controller: _price,
                  hint: '0 €',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  error: _tried && price == null ? 'Indica o preço.' : null,
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ),
            const SizedBox(height: 18),
            ChoiceRow(title: 'Secção', value: sectionValue, topLine: true, onTap: _pickSection),
            // Só nas Bebidas (pedido 2026-12-27, mockups 44 e 44d): o IVA da margem.
            if (layout?.inDrinks(_places) ?? false) ...[
              ChoiceRow(
                title: 'Que bebida é?',
                value: _drinkKind == null
                    ? 'Escolher'
                    : '${drinkKindLabel(_drinkKind!)}, IVA ${restaurantVat(region, full: _fullKind).round()} %',
                onTap: _pickDrinkKind,
              ),
              if (_tried && _drinkKind == null)
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text('Escolhe que bebida é.', style: TextStyle(fontSize: 13, color: red)),
                ),
            ],
            if (_tried && _places.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text('Escolhe a secção onde aparece.', style: TextStyle(fontSize: 13, color: red)),
              ),
            ChoiceRow(
              title: 'Vem incluído em',
              value: _menusValue(_inc, packages, empty: 'Nenhum menu'),
              onTap: packages.isEmpty ? null : () => _pickMenus(group: false),
            ),
            ChoiceRow(
              title: 'Só nos menus de grupo',
              value: _menusValue(_grp, packages, empty: packages.any((p) => p.isGroup) ? 'Nenhum' : 'Sem menus de grupo'),
              onTap: packages.any((p) => p.isGroup) ? () => _pickMenus(group: true) : null,
            ),
            ChoiceRow(title: 'Custo (só tu vês)', value: costSummary(_cost, price ?? 0, _vat), onTap: _editCost),
          ],
        ),
        StickyActionBar(
          note: _loadFailed ? 'Não deu para ler este extra. Volta e abre outra vez.' : null,
          button: Row(children: [
            if (_editing) ...[
              Expanded(child: DangerOutlineButton('Apagar extra', onPressed: _busy ? null : _delete)),
              const SizedBox(width: 10),
            ],
            Expanded(child: PillButton(_busy ? 'A guardar…' : (_editing ? 'Guardar' : 'Juntar extra'), onPressed: _busy || !_loaded ? null : _save)),
          ]),
        ),
      ]),
    );
  }
}

/// «Vem incluído em» (44b) / «Só nos menus de grupo» (44c): os menus com
/// o quadrado e, em cada escolhido, «1 por pessoa» ou «À discrição» com
/// «Durante − 2 h +».
class _MenusSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<ServicePackage> packages;
  final int threshold;
  final bool group;
  final List<PackageLink> selected;
  const _MenusSheet({
    required this.title,
    required this.subtitle,
    required this.packages,
    required this.threshold,
    required this.group,
    required this.selected,
  });
  @override
  State<_MenusSheet> createState() => _MenusSheetState();
}

class _MenusSheetState extends State<_MenusSheet> {
  late final Map<String, PackageLink> _on = {for (final l in widget.selected) l.packageId: l};

  PackageLink _make(String packageId, {String qtyMode = 'per_person', double? hours}) => PackageLink(
        id: '',
        packageId: packageId,
        relation: widget.group ? 'group_includes' : 'includes',
        qtyMode: qtyMode,
        openHours: hours,
      );

  @override
  Widget build(BuildContext context) {
    final n = _on.length;
    return MenuSheetFrame(
      head: SheetHead(title: widget.title, subtitle: widget.subtitle),
      children: [
        for (final p in widget.packages)
          Container(
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SnappyTap(
                onTap: () => setState(() => _on.containsKey(p.id) ? _on.remove(p.id) : _on[p.id] = _make(p.id)),
                semanticLabel: p.name,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(p.name, style: kMenuName),
                        Text(
                          widget.group
                              ? '${priceLabel(p.groupPrice ?? p.price)} por pessoa, a partir de ${widget.threshold}'
                              : '${priceLabel(p.price)} ${p.priceUnit == 'unit' ? 'por peça' : 'por pessoa'}',
                          style: kMenuMeta,
                        ),
                      ]),
                    ),
                    CheckSquare(on: _on.containsKey(p.id)),
                  ]),
                ),
              ),
              if (_on[p.id] case final l?) ...[
                const SizedBox(height: 10),
                SplitPills(
                  labels: const ['1 por pessoa', 'À discrição'],
                  selected: l.qtyMode == 'open' ? 1 : 0,
                  onSelect: (i) => setState(() => _on[p.id] = _make(p.id, qtyMode: i == 1 ? 'open' : 'per_person', hours: i == 1 ? (l.openHours ?? 2) : null)),
                  height: 44,
                ),
                if (l.qtyMode == 'open') ...[
                  const SizedBox(height: 8),
                  Row(children: [
                    const Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Durante', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                        Text('Depois paga-se à parte', style: kMenuMeta),
                      ]),
                    ),
                    RoundStepper(
                      value: '${_hours(l.openHours ?? 2)} h',
                      onMinus: (l.openHours ?? 2) > 0.5 ? () => setState(() => _on[p.id] = _make(p.id, qtyMode: 'open', hours: (l.openHours ?? 2) - 0.5)) : null,
                      onPlus: (l.openHours ?? 2) < 12 ? () => setState(() => _on[p.id] = _make(p.id, qtyMode: 'open', hours: (l.openHours ?? 2) + 0.5)) : null,
                    ),
                  ]),
                ] else ...[
                  const SizedBox(height: 6),
                  const Text('Os seguintes pagam-se à parte.', style: kMenuMeta),
                ],
              ],
            ]),
          ),
      ],
      bottom: SolidButton(n == 0 ? 'Guardar' : 'Guardar, $n ${n == 1 ? 'menu' : 'menus'}', onPressed: () => Navigator.of(context).pop(_on.values.toList())),
    );
  }

  String _hours(double h) => h == h.roundToDouble() ? h.toStringAsFixed(0) : h.toStringAsFixed(1).replaceAll('.', ',');
}


/// «Que bebida é?» (mockup 44d): uma só escolha, com o IVA de cada uma.
class _DrinkKindSheet extends StatefulWidget {
  final String name;
  final String? selected;
  final int normal;
  final int reduced;
  const _DrinkKindSheet({required this.name, required this.selected, required this.normal, required this.reduced});
  @override
  State<_DrinkKindSheet> createState() => _DrinkKindSheetState();
}

class _DrinkKindSheetState extends State<_DrinkKindSheet> {
  late String? _on = widget.selected;

  String _meta(String k) => switch (k) {
        'alcohol' => 'Vinho, cerveja, sangria, cocktails, licores, café com álcool. IVA a ${widget.normal} %.',
        'soft' => 'Coca-Cola, Sumol, Ice Tea, 7Up, Fanta, bebidas energéticas. IVA a ${widget.normal} %.',
        _ => 'Água, água com gás, sumo natural, néctar, café, chá, leite. IVA a ${widget.reduced} %.',
      };

  @override
  Widget build(BuildContext context) => MenuSheetFrame(
        head: SheetHead(
          title: 'Que bebida é?',
          subtitle: '${widget.name.isEmpty ? 'Esta bebida' : widget.name}. Escolhe para a margem sair certa.',
        ),
        children: [
          for (final k in drinkKinds)
            SnappyTap(
              onTap: () => setState(() => _on = k),
              semanticLabel: drinkKindLabel(k),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: k == drinkKinds.last ? null : const Border(bottom: BorderSide(color: AppTheme.line)),
                ),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(drinkKindLabel(k), style: kMenuName),
                      const SizedBox(height: 2),
                      Text(_meta(k), style: kMenuMeta),
                    ]),
                  ),
                  const SizedBox(width: 12),
                  CheckCircle(on: _on == k),
                ]),
              ),
            ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
            child: const Text('Na dúvida, vê como está no teu programa de faturação: tem de ser igual.', style: kMenuMeta),
          ),
        ],
        bottom: SolidButton('Guardar', onPressed: _on == null ? null : () => Navigator.of(context).pop(_on)),
      );
}
