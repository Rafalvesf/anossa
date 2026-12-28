import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/models.dart';
import '../../../core/partner_app/partner_app_providers.dart';
import '../../../core/partner_profile/partner_profile_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/motion.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/onb_kit.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/premium_kit.dart' show PillButton, StickyActionBar;
import '../../../shared/widgets/press_scale.dart';
import '../../../shared/widgets/snappy_tap.dart';
import '../../../shared/widgets/vat_confirm.dart';
import '../screens/partner_pricing_screen.dart' show ItemPhotoPicker, isVagueLine;
import 'cost_screen.dart';
import 'extra_editor.dart';
import 'includes_sheet.dart';
import 'menu_kit.dart';

/// Uma só página para o primeiro menu (08b), o novo (43) e o editar (42):
/// a foto, o nome, o preço e «POR» pessoa / peça, «O que inclui ›» e «Não
/// inclui ›», os GRUPOS (não no primeiro) e o custo (não no primeiro).
class MenuEditorScreen extends ConsumerStatefulWidget {
  final ServicePackage? package;
  final bool first;
  final int position;
  const MenuEditorScreen({super.key, this.package, this.first = false, this.position = 0});

  @override
  ConsumerState<MenuEditorScreen> createState() => _MenuEditorScreenState();
}

class _MenuEditorScreenState extends ConsumerState<MenuEditorScreen> {
  ServicePackage? get _pkg => widget.package;
  bool get _editing => _pkg != null;

  late final _name = TextEditingController(text: _pkg?.name ?? '');
  late final _price = TextEditingController(text: _pkg == null || _pkg!.price == 0 ? '' : eurosField(_pkg!.price));
  late final _groupPrice = TextEditingController(text: _pkg?.groupPrice == null ? '' : eurosField(_pkg!.groupPrice!));
  // A unidade de sempre fica (um pacote 'total' de outro parceiro não passa
  // a «por pessoa» só por se abrir); novo menu começa «por pessoa».
  late String _unit = _pkg?.priceUnit ?? 'person';
  late String? _image = _pkg?.imageUrl;
  late List<String> _includes = [...?_pkg?.includes];
  late List<String> _excludes = [
    for (final l in (_pkg?.excludes ?? '').split('\n'))
      if (l.trim().isNotEmpty) l.trim(),
  ];
  List<PackageLink> _incLinks = [];
  List<PackageLink> _excLinks = [];
  List<PackageLink> _groupLinks = [];
  late bool _isGroup = _pkg?.isGroup ?? false;
  late bool _groupOnly = _pkg?.groupOnly ?? false;
  bool _groupOpen = true;
  List<CostLine> _cost = [];
  double _target = 75;
  bool _costChanged = false;
  bool _loaded = false;
  bool _loadFailed = false;
  bool _tried = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _groupOpen = !_isGroup; // um menu de grupo já ligado abre reduzido (42‴)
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
    _groupPrice.dispose();
    super.dispose();
  }

  /// Lê as ligações e o custo guardados (só ao editar). Até chegarem, o
  /// «Guardar» fica apagado, para nunca gravar listas vazias por cima.
  Future<void> _load() async {
    try {
      final links = await ref.read(partnerPackageLinksProvider.future);
      final ingredients = await ref.read(partnerIngredientsProvider.future);
      final items = await ref.read(partnerItemIngredientsProvider.future);
      final targets = await ref.read(partnerItemTargetsProvider.future);
      if (!mounted) return;
      setState(() {
        _incLinks = [for (final l in links) if (l.packageId == _pkg!.id && l.relation == 'includes') l];
        _excLinks = [for (final l in links) if (l.packageId == _pkg!.id && l.relation == 'excludes') l];
        _groupLinks = [for (final l in links) if (l.packageId == _pkg!.id && l.relation == 'group_includes') l];
        _cost = costLinesFor(packageId: _pkg!.id, ingredients: ingredients, items: items);
        _target = targets[_pkg!.id] ?? 75;
        _loaded = true;
        _loadFailed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  double get _priceValue => parseEuros(_price.text) ?? 0;

  /// O IVA da comida na região do restaurante (13 % no Continente, 12 % na
  /// Madeira, 9 % nos Açores), só para a margem.
  double get _vat => restaurantVat(ref.read(partnerVatRegionProvider).value ?? 'continente');

  Future<void> _editIncludes({required bool excludes}) async {
    final layout = await ref.read(partnerExtraLayoutProvider.future);
    if (!mounted) return;
    final res = await showIncludesSheet(
      context,
      title: excludes ? 'Não inclui' : 'O que inclui',
      subtitle: excludes
          ? '${_menuLabel()}. O cliente pode juntá-lo à parte, com o preço.'
          : '${_menuLabel()}. Junta dos teus extras ou escreve uma linha.',
      layout: layout,
      lines: excludes ? _excludes : _includes,
      links: excludes ? _excLinks : _incLinks,
      relation: excludes ? 'excludes' : 'includes',
      menuName: _menuLabel(),
    );
    if (res == null || !mounted) return;
    setState(() {
      if (excludes) {
        _excludes = res.lines;
        _excLinks = res.links;
      } else {
        _includes = res.lines;
        _incLinks = res.links;
      }
    });
    if (res.newExtra) {
      final id = await openExtraEditor(context, ref);
      if (id != null) await ref.read(partnerExtraLayoutProvider.future);
      if (id != null && mounted) {
        setState(() => (excludes ? _excLinks : _incLinks).add(linkFromKey(linkKey(extraId: id), excludes ? 'excludes' : 'includes')));
      }
      if (mounted) await _editIncludes(excludes: excludes);
    }
  }

  Future<void> _editGroupIncludes() async {
    final layout = await ref.read(partnerExtraLayoutProvider.future);
    if (!mounted) return;
    final res = await showIslandSheet<Set<String>?>(
      context: context,
      isScrollControlled: true,
      builder: (sheet) => ExtrasPicker(
        title: 'Juntar ao menu de grupo',
        subtitle: 'Escolhe dos teus extras. Os grupos têm-nos incluídos no menu.',
        layout: layout,
        selected: {for (final l in _groupLinks) keyOfLink(l)},
        onNewExtra: () => Navigator.of(sheet).pop(const {'new'}),
        onDone: (keys) => Navigator.of(sheet).pop(keys),
      ),
    );
    if (res == null || !mounted) return;
    if (res.contains('new')) {
      final id = await openExtraEditor(context, ref);
      if (id != null) await ref.read(partnerExtraLayoutProvider.future);
      if (id != null && mounted) setState(() => _groupLinks.add(linkFromKey(linkKey(extraId: id), 'group_includes')));
      if (mounted) await _editGroupIncludes();
      return;
    }
    setState(() {
      final keep = [for (final l in _groupLinks) if (res.contains(keyOfLink(l))) l];
      final have = {for (final l in keep) keyOfLink(l)};
      _groupLinks = [...keep, for (final k in res) if (!have.contains(k)) linkFromKey(k, 'group_includes')];
    });
  }

  Future<void> _editCost() async {
    final ingredients = ref.read(partnerIngredientsProvider).value ?? const <Ingredient>[];
    final res = await Navigator.of(context).push<CostResult>(MaterialPageRoute(
      builder: (_) => CostScreen(
        itemName: _menuLabel(),
        isExtra: false,
        price: _priceValue,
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

  String _menuLabel() => _name.text.trim().isEmpty ? (_pkg?.name ?? 'Este menu') : _name.text.trim();

  Future<void> _delete() async {
    final ok = await confirmDelete(
      context,
      title: 'Apagar o ${_pkg!.name}?',
      body: 'Deixa de aparecer na tua página e às mesas. Não dá para voltar atrás.',
      rows: const [('Reservas com este menu', 'Ficam como estão'), ('Extras que inclui', 'Ficam nos teus extras')],
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await removeServicePackage(_pkg!.id);
      _invalidate();
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() => _busy = false);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível apagar. Tenta novamente.')));
      }
    }
  }

  void _invalidate() {
    ref.invalidate(partnerPricingProvider);
    ref.invalidate(partnerPackageLinksProvider);
    ref.invalidate(partnerIngredientsProvider);
    ref.invalidate(partnerItemIngredientsProvider);
    ref.invalidate(partnerItemTargetsProvider);
  }

  Future<void> _save() async {
    if (!_loaded) return;
    setState(() => _tried = true);
    final price = _priceValue;
    if (_name.text.trim().isEmpty || price <= 0) return;
    if (_includes.isEmpty && _incLinks.isEmpty) return;
    if (_includes.any(isVagueLine)) {
      final go = await showIslandDialog<bool>(
        context: context,
        builder: (d) => IslandAlert(
          title: const Text('Algumas linhas não dizem quantidades'),
          content: const Text('Os clientes escolhem melhor quando sabem quantos, quantas horas ou para quantas pessoas. Guardar mesmo assim?'),
          actions: [
            PressScale(child: TextButton(onPressed: () => Navigator.of(d).pop(false), child: const Text('Corrigir'))),
            PressScale(child: FilledButton(onPressed: () => Navigator.of(d).pop(true), child: const Text('Guardar'))),
          ],
        ),
      );
      if (go != true || !mounted) return;
    }
    if (!await confirmVatIncluded(context, price) || !mounted) return;
    setState(() => _busy = true);
    try {
      if (widget.first) await setPartnerPricingMode('packages');
      final id = await saveMenu(
        id: _pkg?.id,
        name: _name.text.trim(),
        price: price,
        priceUnit: _unit,
        includes: _includes,
        excludes: _excludes.isEmpty ? null : _excludes.join('\n'),
        imageUrl: _image,
        isGroup: _isGroup,
        groupOnly: _groupOnly,
        groupPrice: parseEuros(_groupPrice.text),
        vatRate: _vat,
        position: _pkg?.position ?? widget.position,
      );
      await setPackageLinks(id, 'includes', _incLinks);
      await setPackageLinks(id, 'excludes', _excLinks);
      await setPackageLinks(id, 'group_includes', _isGroup ? _groupLinks : const []);
      if (_costChanged) {
        await persistCost(
          packageId: id,
          lines: _cost,
          targetMargin: _target,
          ingredients: ref.read(partnerIngredientsProvider).value ?? const [],
        );
      }
      _invalidate();
      await ref.read(partnerProfileControllerProvider.notifier).refreshReviewStatus();
      if (!mounted) return;
      if (widget.first) {
        context.pushReplacement('/partner-pricing/extras');
      } else {
        Navigator.of(context).pop(true);
      }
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
    ref.watch(partnerVatRegionProvider);
    final threshold = ref.watch(partnerGroupThresholdProvider).value ?? 9;
    const red = Color(0xFFC8553D);
    final price = _priceValue;
    final noIncludes = _tried && _includes.isEmpty && _incLinks.isEmpty;
    final groupPrice = parseEuros(_groupPrice.text);
    final groupSummary = [
      'A partir de $threshold',
      if (groupPrice != null) '${priceLabel(groupPrice)} por pessoa',
      if (_groupLinks.isNotEmpty) '${_groupLinks.length} ${_groupLinks.length == 1 ? 'extra incluído' : 'extras incluídos'}',
    ].join(', ');

    return GradientScaffold(
      background: AppBackground.feed,
      body: Stack(children: [
        KitPage(
          pinnedBack: true,
          bottom: 170,
          children: [
            const KitHeader(),
            KitTitle(
              widget.first ? 'O teu primeiro menu' : (_editing ? _pkg!.name : 'Novo menu'),
              subtitle: widget.first
                  ? 'É o que os clientes veem e escolhem depois de reservar.'
                  : _editing
                      ? 'As mudanças aparecem logo na tua página.'
                      : 'Os clientes veem logo na tua página.',
            ),
            const SizedBox(height: 20),
            ItemPhotoPicker(
              url: _image,
              label: _image == null ? 'Juntar foto' : 'Mudar foto',
              sub: _image == null ? 'Opcional' : 'Quadrada, aparece com 52 na lista',
              onChanged: (u) => setState(() => _image = u),
            ),
            const SizedBox(height: 18),
            const MenuCaps('Nome'),
            OnbField(
              controller: _name,
              hint: 'Ex.: Menu Tasca',
              maxLength: 40,
              error: _tried && _name.text.trim().isEmpty ? 'Dá um nome ao menu.' : null,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  const MenuCaps('Preço'),
                  OnbField(
                    controller: _price,
                    hint: '0 €',
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    error: _tried && price <= 0 ? 'Escreve o preço.' : null,
                    onChanged: (_) => setState(() {}),
                  ),
                ]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  const MenuCaps('Por'),
                  SplitPills(
                    labels: const ['pessoa', 'peça'],
                    selected: switch (_unit) { 'person' => 0, 'unit' => 1, _ => -1 },
                    onSelect: (i) => setState(() => _unit = i == 1 ? 'unit' : 'person'),
                    height: 52,
                  ),
                ]),
              ),
            ]),
            const SizedBox(height: 18),
            ChoiceRow(
              title: 'O que inclui',
              value: includesSummary(layout, _includes, _incLinks),
              topLine: true,
              onTap: () => _editIncludes(excludes: false),
            ),
            if (noIncludes)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text('Escreve pelo menos uma coisa que o menu inclui.', style: TextStyle(fontSize: 13, color: red)),
              ),
            ChoiceRow(
              title: 'Não inclui',
              value: includesSummary(layout, _excludes, _excLinks, empty: 'Opcional'),
              onTap: () => _editIncludes(excludes: true),
            ),
            if (widget.first) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppTheme.green50, border: Border.all(color: AppTheme.green100), borderRadius: BorderRadius.circular(6)),
                child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('A seguir: os extras', style: kMenuName),
                  SizedBox(height: 4),
                  Text('Entradas, bebidas e sobremesas que os clientes juntam ao menu. Mais menus juntas depois em «Menus e preços».', style: kMenuMeta),
                ]),
              ),
            ] else ...[
              const MenuCaps('Grupos', top: 24, bottom: 4),
              _GroupHeader(
                isGroup: _isGroup,
                open: _groupOpen,
                threshold: threshold,
                summary: groupSummary,
                onToggle: (v) => setState(() {
                  _isGroup = v;
                  if (v) _groupOpen = true;
                }),
                onCollapse: () => setState(() => _groupOpen = !_groupOpen),
                onLugares: () => context.push('/partner-availability'),
              ),
              AnimatedSize(
                duration: reduceMotion(context) ? Duration.zero : const Duration(milliseconds: 280),
                curve: Curves.easeOut,
                alignment: Alignment.topCenter,
                child: !_isGroup || !_groupOpen
                    ? const SizedBox(width: double.infinity)
                    : Container(
                        margin: const EdgeInsets.only(top: 0),
                        padding: const EdgeInsets.only(left: 16),
                        decoration: const BoxDecoration(border: Border(left: BorderSide(color: AppTheme.green100, width: 3))),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
                            child: Row(children: [
                              const Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('Só para grupos', style: kMenuName),
                                  Text('Ligado, só os grupos veem este menu. Desligado, aparece a todos e os grupos veem o preço de grupo.', style: kMenuMeta),
                                ]),
                              ),
                              const SizedBox(width: 8),
                              _Toggle(value: _groupOnly, onChanged: (v) => setState(() => _groupOnly = v)),
                            ]),
                          ),
                          const MenuCaps('Preço para grupos (opcional)', top: 14),
                          OnbField(
                            controller: _groupPrice,
                            hint: 'Ex.: 16 €',
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            trailing: const Text('por pessoa', style: TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                            onChanged: (_) => setState(() {}),
                          ),
                          const SizedBox(height: 6),
                          Text(
                              price > 0
                                  ? 'Vazio, o grupo paga os ${priceLabel(price)} de sempre. Os grupos veem só o preço de grupo.'
                                  : 'Vazio, o grupo paga o preço de sempre. Os grupos veem só o preço de grupo.',
                              style: kMenuMeta),
                          const SizedBox(height: 6),
                          ChoiceRow(
                            title: 'Inclui também',
                            value: includesSummary(layout, const [], _groupLinks),
                            topLine: true,
                            onTap: _editGroupIncludes,
                          ),
                        ]),
                      ),
              ),
              const SizedBox(height: 16),
              ChoiceRow(
                title: 'Custo (só tu vês)',
                value: costSummary(_cost, price, _vat),
                topLine: true,
                onTap: _editCost,
              ),
            ],
          ],
        ),
        StickyActionBar(
          note: _loadFailed ? 'Não deu para ler o que o menu inclui. Volta e abre outra vez.' : (widget.first ? 'Os clientes veem logo na tua página' : null),
          button: widget.first
              ? PillButton(_busy ? 'A guardar…' : 'Guardar menu e avançar', onPressed: _busy ? null : _save)
              : Row(children: [
                  if (_editing) ...[
                    Expanded(child: DangerOutlineButton('Apagar menu', onPressed: _busy ? null : _delete)),
                    const SizedBox(width: 10),
                  ],
                  Expanded(child: PillButton(_busy ? 'A guardar…' : (_editing ? 'Guardar' : 'Guardar menu'), onPressed: _busy || !_loaded ? null : _save)),
                ]),
        ),
      ]),
    );
  }
}

/// «Menu de grupo» com o interruptor, a frase dos Lugares e a seta ⌃ / ⌄
/// para reduzir (42‴: reduzida mostra o resumo).
class _GroupHeader extends StatelessWidget {
  final bool isGroup;
  final bool open;
  final int threshold;
  final String summary;
  final ValueChanged<bool> onToggle;
  final VoidCallback onCollapse;
  final VoidCallback onLugares;
  const _GroupHeader({
    required this.isGroup,
    required this.open,
    required this.threshold,
    required this.summary,
    required this.onToggle,
    required this.onCollapse,
    required this.onLugares,
  });
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Menu de grupo', style: kMenuName),
              if (isGroup && !open)
                Text(summary, style: kMenuMeta)
              else
                SnappyTap(
                  onTap: onLugares,
                  semanticLabel: 'Lugares',
                  child: Text.rich(TextSpan(style: kMenuMeta, children: [
                    TextSpan(text: 'Para grupos a partir de $threshold pessoas, como nos '),
                    const TextSpan(text: 'Lugares ›', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.action)),
                  ])),
                ),
            ]),
          ),
          if (isGroup) CollapseCaret(open: open, onTap: onCollapse),
          const SizedBox(width: 4),
          _Toggle(value: isGroup, onChanged: onToggle),
        ]),
      );
}

class _Toggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _Toggle({required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) => Switch(
        value: value,
        onChanged: onChanged,
        activeTrackColor: AppTheme.action,
        activeThumbColor: Colors.white,
      );
}

/// Abre «Editar menu» / «Novo menu» e devolve `true` se mudou.
Future<bool> openMenuEditor(BuildContext context, {ServicePackage? package, int position = 0}) async {
  final r = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => MenuEditorScreen(package: package, position: position)));
  return r == true;
}

