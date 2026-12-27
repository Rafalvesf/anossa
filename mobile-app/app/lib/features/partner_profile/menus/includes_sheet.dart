import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';

import '../../../core/models/models.dart';
import '../../../core/partner_app/extra_layout.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/onb_kit.dart';
import '../../../shared/widgets/sized_network_image.dart';
import '../../../shared/widgets/snappy_tap.dart';
import 'menu_kit.dart';

/// Chave de uma coisa ligada a um menu: um extra, uma secção fixa inteira
/// ou uma secção criada / parte.
String linkKey({String? extraId, String? base, String? groupId}) =>
    extraId != null ? 'e:$extraId' : base != null ? 'b:$base' : 'g:$groupId';

String keyOfLink(PackageLink l) => linkKey(extraId: l.extraId, base: l.base, groupId: l.groupId);

PackageLink linkFromKey(String key, String relation, {String qtyMode = 'per_person', double? openHours}) {
  final v = key.substring(2);
  return PackageLink(
    id: '',
    packageId: '',
    relation: relation,
    extraId: key.startsWith('e:') ? v : null,
    base: key.startsWith('b:') ? v : null,
    groupId: key.startsWith('g:') ? v : null,
    qtyMode: qtyMode,
    openHours: openHours,
  );
}

/// O nome de uma coisa ligada e de onde vem («Dos teus extras, bebidas,
/// vinhos», «A secção toda»).
(String, String) linkLabel(ExtraLayout layout, PackageLink l) {
  if (l.extraId != null) {
    final e = layout.extras.where((x) => x.id == l.extraId).firstOrNull;
    if (e == null) return ('Extra apagado', 'Já não está nos teus extras');
    final where = layout.sectionLabelOf(e.id).toLowerCase().replaceAll(' › ', ', ');
    return (e.name, 'Dos teus extras, $where');
  }
  if (l.base != null) return (ExtraLayout.baseLabel(l.base!), 'A secção toda');
  final g = layout.group(l.groupId);
  if (g == null) return ('Secção apagada', '');
  return (layout.placementLabel(ExtraPlacement(extraId: '', groupId: g.id)), g.isPart ? 'A parte toda' : 'A secção toda');
}

/// O resumo de uma linha «O que inclui ›»: as linhas escritas e os extras.
String includesSummary(ExtraLayout? layout, List<String> lines, List<PackageLink> links, {String empty = 'Nada ainda'}) {
  final names = [
    ...lines,
    if (layout != null) for (final l in links) linkLabel(layout, l).$1,
  ];
  if (names.isEmpty) return empty;
  final j = joinNames(names);
  return j[0] + j.substring(1);
}

class IncludesResult {
  final List<String> lines;
  final List<PackageLink> links;
  final bool newExtra; // «+ Novo extra»: abre a página do extra e volta
  const IncludesResult(this.lines, this.links, {this.newExtra = false});
}

/// «O que inclui» / «Não inclui» (42a, 42b): as linhas escritas e os
/// extras (ou secções inteiras) com «×», «+ Juntar extra» (os extras no
/// próprio popup, como o 42″), «+ Escrever linha» e «Guardar».
Future<IncludesResult?> showIncludesSheet(
  BuildContext context, {
  required String title,
  required String subtitle,
  required ExtraLayout layout,
  required List<String> lines,
  required List<PackageLink> links,
  required String relation,
  required String menuName,
}) =>
    showIslandSheet<IncludesResult>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _IncludesSheet(
        title: title,
        subtitle: subtitle,
        layout: layout,
        lines: lines,
        links: links,
        relation: relation,
        menuName: menuName,
      ),
    );

class _IncludesSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final ExtraLayout layout;
  final List<String> lines;
  final List<PackageLink> links;
  final String relation;
  final String menuName;
  const _IncludesSheet({
    required this.title,
    required this.subtitle,
    required this.layout,
    required this.lines,
    required this.links,
    required this.relation,
    required this.menuName,
  });
  @override
  State<_IncludesSheet> createState() => _IncludesSheetState();
}

class _IncludesSheetState extends State<_IncludesSheet> {
  late final List<String> _lines = [...widget.lines];
  late final List<PackageLink> _links = [...widget.links];
  final _write = TextEditingController();
  bool _writing = false;
  bool _picking = false;

  @override
  void dispose() {
    _write.dispose();
    super.dispose();
  }

  void _addLine() {
    final t = _write.text.trim();
    if (t.isEmpty) return;
    setState(() {
      _lines.add(t);
      _write.clear();
      _writing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_picking) {
      return ExtrasPicker(
        title: 'Juntar ao menu',
        subtitle: 'O que vem ${widget.relation == 'excludes' ? 'à parte' : 'incluído'} no ${widget.menuName}.',
        layout: widget.layout,
        selected: {for (final l in _links) keyOfLink(l)},
        allowSections: widget.relation == 'excludes',
        onBack: () => setState(() => _picking = false),
        onNewExtra: () => Navigator.of(context).pop(IncludesResult(_lines, _links, newExtra: true)),
        onDone: (keys) => setState(() {
          final keep = [for (final l in _links) if (keys.contains(keyOfLink(l))) l];
          final have = {for (final l in keep) keyOfLink(l)};
          _links
            ..clear()
            ..addAll(keep)
            ..addAll([for (final k in keys) if (!have.contains(k)) linkFromKey(k, widget.relation)]);
          _picking = false;
        }),
      );
    }
    Widget row({required String name, required String meta, String? photo, bool showPhoto = false, required VoidCallback onRemove}) => Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
          child: Row(children: [
            if (showPhoto) ...[
              ItemThumb(url: photo, size: 40),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name, style: kMenuName),
                if (meta.isNotEmpty) Text(meta, style: kMenuMeta),
              ]),
            ),
            SnappyTap(
              onTap: onRemove,
              semanticLabel: 'Tirar $name',
              child: const SizedBox(width: 44, height: 44, child: Icon(Hi.xMark, size: 22, color: AppTheme.inkMuted)),
            ),
          ]),
        );
    return MenuSheetFrame(
      storageKey: 'includes-${widget.relation}',
      head: SheetHead(title: widget.title, subtitle: widget.subtitle),
      children: [
        for (final (i, l) in _lines.indexed) row(name: l, meta: 'Escrito por ti', onRemove: () => setState(() => _lines.removeAt(i))),
        for (final l in [..._links])
          Builder(builder: (_) {
            final (name, meta) = linkLabel(widget.layout, l);
            final e = l.extraId == null ? null : widget.layout.extras.where((x) => x.id == l.extraId).firstOrNull;
            return row(name: name, meta: meta, showPhoto: l.extraId != null, photo: e?.imageUrl, onRemove: () => setState(() => _links.remove(l)));
          }),
        if (_writing) ...[
          const SizedBox(height: 14),
          OnbField(controller: _write, hint: 'Ex.: Prato do dia', autofocus: true, onChanged: (_) => setState(() {})),
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerLeft, child: LineButton('Juntar linha', height: 36, expand: false, onPressed: _write.text.trim().isEmpty ? null : _addLine)),
        ],
        const SizedBox(height: 14),
        Row(children: [
          LineButton('+ Juntar extra', height: 44, expand: false, onPressed: () => setState(() => _picking = true)),
          const SizedBox(width: 10),
          if (!_writing) LineButton('+ Escrever linha', height: 44, expand: false, onPressed: () => setState(() => _writing = true)),
        ]),
      ],
      bottom: SolidButton('Guardar', onPressed: () {
        final pending = _write.text.trim();
        Navigator.of(context).pop(IncludesResult([..._lines, if (pending.isNotEmpty) pending], _links));
      }),
    );
  }
}

/// Os extras por secção com a foto, o preço 16 negrito e o quadrado
/// (42″, 08b′): «+ Novo extra» e «Juntar N extras». Com [allowSections]
/// também se escolhe a secção toda (o «Não inclui»).
class ExtrasPicker extends StatefulWidget {
  final String title;
  final String subtitle;
  final ExtraLayout layout;
  final Set<String> selected;
  final bool allowSections;
  final VoidCallback? onBack;
  final VoidCallback onNewExtra;
  final ValueChanged<Set<String>> onDone;
  const ExtrasPicker({
    super.key,
    required this.title,
    required this.subtitle,
    required this.layout,
    required this.selected,
    required this.onNewExtra,
    required this.onDone,
    this.allowSections = false,
    this.onBack,
  });
  @override
  State<ExtrasPicker> createState() => _ExtrasPickerState();
}

class _ExtrasPickerState extends State<ExtrasPicker> {
  late final Set<String> _on = {...widget.selected};

  void _toggle(String k) => setState(() => _on.contains(k) ? _on.remove(k) : _on.add(k));

  @override
  Widget build(BuildContext context) {
    final sections = widget.layout.sections(hideEmpty: true);
    final extrasCount = _on.where((k) => k.startsWith('e:')).length;
    final total = _on.length;
    if (sections.isEmpty) {
      return MenuSheetFrame(
        head: SheetHead(title: widget.title, subtitle: widget.subtitle, onBack: widget.onBack),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ainda sem extras', style: kMenuName),
              SizedBox(height: 2),
              Text('Cria o primeiro: fica já neste menu e nos teus extras.', style: kMenuMeta),
            ]),
          ),
        ],
        bottom: SolidButton('+ Novo extra', onPressed: widget.onNewExtra),
      );
    }
    Widget pickRow({required String key, required String name, String? photo, double? price, bool isSection = false}) => SnappyTap(
          onTap: () => _toggle(key),
          semanticLabel: name,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
            child: Row(children: [
              if (!isSection) ...[ItemThumb(url: photo, size: 40), const SizedBox(width: 12)],
              Expanded(child: Text(name, style: kMenuName)),
              if (price != null) ...[
                Text(priceLabel(price), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                const SizedBox(width: 12),
              ],
              CheckSquare(on: _on.contains(key)),
            ]),
          ),
        );
    return MenuSheetFrame(
      storageKey: 'extras-picker',
      head: SheetHead(title: widget.title, subtitle: widget.subtitle, onBack: widget.onBack),
      children: [
        for (final s in sections) ...[
          MenuCaps(s.label, top: 12),
          if (widget.allowSections)
            pickRow(
              key: s.base != null ? linkKey(base: s.base) : linkKey(groupId: s.group!.id),
              name: '${s.label}, a secção toda',
              isSection: true,
            ),
          for (final e in s.all) pickRow(key: linkKey(extraId: e.id), name: e.name, photo: e.imageUrl, price: e.price),
        ],
        const SizedBox(height: 16),
        LineButton('+ Novo extra', height: 44, onPressed: widget.onNewExtra),
        const SizedBox(height: 8),
        const Text('O novo extra fica também nos teus extras.', style: kMenuMeta),
      ],
      bottom: SolidButton(
        total == 0
            ? 'Guardar'
            : total == extrasCount
                ? 'Juntar $total ${total == 1 ? 'extra' : 'extras'}'
                : 'Juntar $total',
        onPressed: () => widget.onDone(_on),
      ),
    );
  }
}

/// Quadrado com a foto de um menu ou extra (cantos 6 e a sombra das fotos),
/// ou cinzento sem foto.
class ItemThumb extends StatelessWidget {
  final String? url;
  final double size;
  const ItemThumb({super.key, required this.url, required this.size});
  @override
  Widget build(BuildContext context) {
    // Sem foto (mockup 08): o quadrado cinzento reto com «Foto», sem sombra.
    if (url == null || url!.isEmpty) {
      return Container(
        width: size,
        height: size,
        color: AppTheme.inset,
        alignment: Alignment.center,
        child: const Text('Foto', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.inkMuted)),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
      clipBehavior: Clip.antiAlias,
      child: SizedNetworkImage(url!, width: size, height: size, fit: BoxFit.cover),
    );
  }
}
