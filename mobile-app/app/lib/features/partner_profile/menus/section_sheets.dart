import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/models.dart';
import '../../../core/partner_app/partner_app_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/onb_kit.dart';
import '../../../shared/widgets/snappy_tap.dart';
import 'menu_kit.dart';

/// Chave de uma secção ou parte: 'b:drinks' (secção fixa) ou 'g:<id>'.
String sectionKeyOf(ExtraPlacement p) => p.base != null ? 'b:${p.base}' : 'g:${p.groupId}';

ExtraPlacement placementOfKey(String k) =>
    k.startsWith('b:') ? ExtraPlacement(extraId: '', base: k.substring(2)) : ExtraPlacement(extraId: '', groupId: k.substring(2));

/// Popup «Secção» do extra (44a): as secções com as partes (› fechada, ⌄
/// aberta), a secção toda ou só uma parte (o quadrado a meio), «+ Nova
/// parte», «+ Nova secção» e «Editar secções» — tudo no próprio popup.
Future<List<ExtraPlacement>?> showSectionPicker(BuildContext context, {required List<ExtraPlacement> selected}) =>
    showIslandSheet<List<ExtraPlacement>>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _SectionsSheet(selected: {for (final p in selected) sectionKeyOf(p)}, start: 'pick'),
    );

/// «Nova secção» (44′), a partir de «Menus e preços».
Future<void> showNewSectionSheet(BuildContext context) => showIslandSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _SectionsSheet(selected: {}, start: 'newSection'),
    );

/// Editar uma secção (44‴): a fixa só com as partes; a criada com o nome,
/// as partes e «Apagar secção».
Future<void> showEditSectionSheet(BuildContext context, {String? base, String? groupId}) => showIslandSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _SectionsSheet(selected: const {}, start: base != null ? 'edit:b:$base' : 'edit:g:$groupId'),
    );

class _SectionsSheet extends ConsumerStatefulWidget {
  final Set<String> selected;
  final String start;
  const _SectionsSheet({required this.selected, required this.start});
  @override
  ConsumerState<_SectionsSheet> createState() => _SectionsSheetState();
}

class _SectionsSheetState extends ConsumerState<_SectionsSheet> {
  late final Set<String> _on = {...widget.selected};
  final Set<String> _open = {};
  late final List<String> _steps = [widget.start];
  // Uma caixa de escrever por passo, para o nome de um passo não passar para outro.
  final List<TextEditingController> _fields = [TextEditingController()];
  TextEditingController get _field => _fields.last;
  bool _seeded = false;
  // O passo «Apagar …?» (42e) dentro do próprio popup.
  ({String title, String body, List<(String, String)> rows, Future<void> Function() action})? _confirm;
  String? _moveTo;
  bool _busy = false;
  bool _tried = false;

  String get _step => _steps.last;
  bool get _standalone => _steps.length == 1 && widget.start != 'pick';

  @override
  void initState() {
    super.initState();
    // As secções com uma parte escolhida abrem logo.
    for (final k in widget.selected) {
      if (k.startsWith('g:')) _pendingOpen.add(k.substring(2));
    }
  }

  final Set<String> _pendingOpen = {};

  @override
  void dispose() {
    for (final f in _fields) {
      f.dispose();
    }
    super.dispose();
  }

  void _go(String step, {String text = ''}) => setState(() {
        _fields.add(TextEditingController(text: text));
        _tried = false;
        _moveTo = null;
        _steps.add(step);
      });

  void _ask({required String title, required String body, List<(String, String)> rows = const [], required Future<void> Function() action}) {
    _confirm = (title: title, body: body, rows: rows, action: action);
    _go('confirm');
  }

  void _back() {
    if (_steps.length <= 1) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _steps.removeLast();
      _fields.removeLast().dispose();
      _tried = false;
    });
  }

  Future<void> _run(Future<void> Function() f) async {
    setState(() => _busy = true);
    try {
      await f();
      ref.invalidate(partnerExtraGroupsProvider);
      ref.invalidate(partnerExtraPlacementsProvider);
      ref.invalidate(partnerOwnExtrasProvider);
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível guardar. Tenta novamente.')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ------------------------------------------------------------ escolher

  List<ExtraGroup> _partsOfKey(ExtraLayout l, String key) =>
      key.startsWith('b:') ? l.partsOf(base: key.substring(2)) : l.partsOf(sectionId: key.substring(2));

  String _labelOf(ExtraLayout l, String key) => l.placementLabel(placementOfKey(key));

  int _countIn(ExtraLayout l, String key) {
    for (final s in l.sections()) {
      final sk = s.base != null ? 'b:${s.base}' : 'g:${s.group!.id}';
      if (sk == key) return s.all.length;
      for (final (p, list) in s.parts) {
        if ('g:${p.id}' == key) return list.length;
      }
    }
    return 0;
  }

  String _extras(int n) => n == 0 ? 'Ainda sem extras' : '$n ${n == 1 ? 'extra' : 'extras'}';

  void _toggleSection(ExtraLayout l, String key) => setState(() {
        if (_on.contains(key)) {
          _on.remove(key);
        } else {
          _on.add(key);
          for (final p in _partsOfKey(l, key)) {
            _on.remove('g:${p.id}');
          }
        }
      });

  void _togglePart(String sectionKey, String partKey) => setState(() {
        _on.remove(sectionKey);
        _on.contains(partKey) ? _on.remove(partKey) : _on.add(partKey);
      });

  Widget _pick(ExtraLayout l) {
    for (final id in [..._pendingOpen]) {
      final g = l.group(id);
      if (g != null && g.isPart) _open.add(g.base != null ? 'b:${g.base}' : 'g:${g.parentId}');
      _pendingOpen.remove(id);
    }
    final sectionKeys = [for (final (k, _) in kExtraSections) 'b:$k', for (final g in l.customSections) 'g:${g.id}'];
    final chosen = [for (final k in _on) _labelOf(l, k).split(' › ').last];
    return MenuSheetFrame(
      storageKey: _step,
      head: SheetHead(
        title: 'Secção',
        subtitle: 'Onde o extra aparece aos clientes. Escolhe a secção toda ou só uma parte. Toca na seta para ver as partes.',
        action: 'Editar secções',
        onAction: () => _go('editAll'),
      ),
      children: [
        for (final key in sectionKeys)
          Builder(builder: (_) {
            final parts = _partsOfKey(l, key);
            final picked = [for (final p in parts) if (_on.contains('g:${p.id}')) p];
            final open = _open.contains(key);
            final meta = picked.isNotEmpty
                ? 'Só ${joinNames([for (final p in picked) p.name])}, ${picked.length} de ${parts.length}'
                : parts.isNotEmpty
                    ? [for (final p in parts) p.name].join(', ')
                    : _extras(_countIn(l, key));
            return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SnappyTap(
                onTap: () => _toggleSection(l, key),
                semanticLabel: _labelOf(l, key),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Flexible(child: Text(_labelOf(l, key), style: kMenuName)),
                          SnappyTap(
                            onTap: () => setState(() => open ? _open.remove(key) : _open.add(key)),
                            semanticLabel: open ? 'Fechar as partes' : 'Ver as partes',
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              child: Icon(open ? Hi.chevronDown : Hi.chevronRight, size: 20, color: AppTheme.inkMuted),
                            ),
                          ),
                        ]),
                        Text(meta, style: kMenuMeta),
                      ]),
                    ),
                    CheckSquare(on: _on.contains(key), partial: picked.isNotEmpty),
                  ]),
                ),
              ),
              if (open) ...[
                for (final p in parts)
                  SnappyTap(
                    onTap: () => _togglePart(key, 'g:${p.id}'),
                    semanticLabel: p.name,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(28, 12, 0, 12),
                      decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
                      child: Row(children: [
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(p.name, style: kMenuName),
                            Text(_extras(_countIn(l, 'g:${p.id}')), style: kMenuMeta),
                          ]),
                        ),
                        CheckSquare(on: _on.contains('g:${p.id}')),
                      ]),
                    ),
                  ),
                PlusRow('Nova parte', indent: 28, bottomLine: true, onTap: () => _go('newPart:$key')),
              ],
            ]);
          }),
        PlusRow('Nova secção', onTap: () => _go('newSection')),
      ],
      bottom: SolidButton(chosen.isEmpty ? 'Guardar' : 'Guardar, ${joinNames(chosen)}',
          onPressed: _on.isEmpty ? null : () => Navigator.of(context).pop([for (final k in _on) placementOfKey(k)])),
    );
  }

  // ------------------------------------------------------------- criar

  Widget _nameStep({
    required String title,
    required String subtitle,
    required String caps,
    required String hint,
    String? note,
    required String go,
    required Future<void> Function(String name) save,
    Future<void> Function()? delete,
    String? deleteLabel,
  }) =>
      MenuSheetFrame(
        storageKey: _step,
        head: SheetHead(title: title, subtitle: subtitle, onBack: _standalone ? null : _back),
        children: [
          MenuCaps(caps, top: 8),
          OnbField(
            controller: _field,
            hint: hint,
            maxLength: 40,
            autofocus: true,
            error: _tried && _field.text.trim().isEmpty ? 'Escreve o nome.' : null,
            onChanged: (_) => setState(() {}),
          ),
          if (note != null) Text(note, style: kMenuMeta),
        ],
        bottom: Row(children: [
          if (delete != null) ...[
            Expanded(child: DangerOutlineButton(deleteLabel ?? 'Apagar', onPressed: _busy ? null : delete)),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: SolidButton(go, onPressed: _busy
                ? null
                : () async {
                    setState(() => _tried = true);
                    final n = _field.text.trim();
                    if (n.isEmpty) return;
                    await save(n);
                  }),
          ),
        ]),
      );

  Future<void> _done() async {
    if (_standalone) {
      if (mounted) Navigator.of(context).pop();
    } else {
      _back();
    }
  }

  // ----------------------------------------------------- editar secções

  Widget _editAll(ExtraLayout l) {
    Widget row({required String key, required String title, required String meta, required bool fixed}) => SwipeRow(
          onEdit: () => _go('edit:$key', text: fixed ? '' : title),
          onDelete: fixed ? null : () => _askDeleteSection(l, key.substring(2)),
          child: SnappyTap(
            onTap: () => _go('edit:$key', text: fixed ? '' : title),
            semanticLabel: title,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: kMenuName),
                    Text(meta, style: kMenuMeta),
                  ]),
                ),
                const Icon(Hi.chevronRight, size: 20, color: AppTheme.inkMuted),
              ]),
            ),
          ),
        );
    return MenuSheetFrame(
      storageKey: _step,
      head: SheetHead(
        title: 'Editar secções',
        subtitle: 'Desliza para a esquerda para editar ou apagar, ou toca na secção. Entradas, Bebidas e Sobremesas ficam sempre (só o lápis).',
        onBack: _back,
      ),
      children: [
        const MenuCaps('As tuas secções', top: 8),
        for (final (k, label) in kExtraSections)
          Builder(builder: (_) {
            final parts = l.partsOf(base: k);
            return row(
              key: 'b:$k',
              title: label,
              meta: parts.isEmpty ? 'Fica sempre' : 'Fica sempre. ${[for (final p in parts) p.name].join(', ')}',
              fixed: true,
            );
          }),
        for (final g in l.customSections) row(key: 'g:${g.id}', title: g.name, meta: _extras(_countIn(l, 'g:${g.id}')), fixed: false),
        const SizedBox(height: 14),
        LineButton('+ Nova secção', height: 44, onPressed: () => _go('newSection')),
        const SizedBox(height: 8),
        const Text('Ao apagar uma secção com extras, escolhes para que secção eles passam.', style: kMenuMeta),
      ],
      bottom: SolidButton('Feito', onPressed: _back),
    );
  }

  Widget _editOne(ExtraLayout l, String key) {
    final fixed = key.startsWith('b:');
    final parts = _partsOfKey(l, key);
    final label = _labelOf(l, key);
    final g = fixed ? null : l.group(key.substring(2));
    if (!fixed && g == null) return _editAll(l);
    return MenuSheetFrame(
      storageKey: _step,
      head: SheetHead(
        title: fixed ? label : g!.name,
        subtitle: fixed ? 'Fica sempre. O nome não muda; as partes, sim.' : 'Muda o nome, as partes ou apaga a secção.',
        onBack: _standalone ? null : _back,
      ),
      children: [
        if (!fixed) ...[
          const MenuCaps('Nome da secção', top: 8),
          OnbField(controller: _field, maxLength: 40, error: _tried && _field.text.trim().isEmpty ? 'Escreve o nome.' : null, onChanged: (_) => setState(() {})),
        ],
        const MenuCaps('Partes', top: 16, bottom: 4),
        for (final p in parts)
          SwipeRow(
            onEdit: () => _go('editPart:${p.id}', text: p.name),
            onDelete: () => _askDeletePart(l, key, p),
            child: SnappyTap(
              onTap: () => _go('editPart:${p.id}', text: p.name),
              semanticLabel: p.name,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.name, style: kMenuName),
                      Text(_extras(_countIn(l, 'g:${p.id}')), style: kMenuMeta),
                    ]),
                  ),
                  const Icon(Hi.chevronRight, size: 20, color: AppTheme.inkMuted),
                ]),
              ),
            ),
          ),
        PlusRow('Nova parte', onTap: () => _go('newPart:$key')),
        Text(
            parts.isEmpty
                ? 'As partes arrumam a secção (p.ex. Vinhos, Cervejas).'
                : 'Desliza uma parte para a editar ou apagar. Ao apagar, os extras dela ficam em ${fixed ? label : g!.name}.',
            style: kMenuMeta),
      ],
      bottom: Row(children: [
        if (!fixed) ...[
          Expanded(child: DangerOutlineButton('Apagar secção', onPressed: _busy ? null : () => _askDeleteSection(l, g!.id))),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: SolidButton('Guardar', onPressed: _busy
              ? null
              : () async {
                  if (!fixed) {
                    setState(() => _tried = true);
                    final n = _field.text.trim();
                    if (n.isEmpty) return;
                    if (n != g!.name) await _run(() => saveExtraGroup(id: g.id, kind: 'section', name: n).then((_) {}));
                  }
                  await _done();
                }),
        ),
      ]),
    );
  }

  /// «Apagar Vinhos?»; depois de apagar, volta [backAfter] passos.
  void _askDeletePart(ExtraLayout l, String sectionKey, ExtraGroup p, {int backAfter = 1}) => _ask(
        title: 'Apagar ${p.name}?',
        body: 'Deixa de aparecer aos clientes. Não dá para voltar atrás.',
        rows: [('Extras desta parte', 'Ficam em ${_labelOf(l, sectionKey)}')],
        action: () async {
          await _run(() => removeExtraGroup(
                p.id,
                moveTo: sectionKey.startsWith('g:') ? sectionKey.substring(2) : null,
                moveToBase: sectionKey.startsWith('b:') ? sectionKey.substring(2) : null,
              ));
          for (var i = 0; i < backAfter && mounted; i++) {
            _back();
          }
        },
      );

  Future<void> _askDeleteSection(ExtraLayout l, String groupId) async {
    final g = l.group(groupId);
    if (g == null) return;
    if (_countIn(l, 'g:$groupId') > 0) {
      _go('delete:$groupId');
      return;
    }
    final fromEdit = _step.startsWith('edit:');
    _ask(
      title: 'Apagar ${g.name}?',
      body: 'Deixa de aparecer aos clientes. Não dá para voltar atrás.',
      action: () async {
        await _run(() => _deleteSection(l, groupId, null));
        if (!mounted) return;
        _back(); // sai do «Apagar …?»
        if (fromEdit) await _done();
      },
    );
  }

  Future<void> _deleteSection(ExtraLayout l, String groupId, String? moveKey) async {
    // As partes primeiro (os extras delas passam para o mesmo sítio).
    for (final p in l.partsOf(sectionId: groupId)) {
      await removeExtraGroup(p.id,
          moveTo: moveKey != null && moveKey.startsWith('g:') ? moveKey.substring(2) : null,
          moveToBase: moveKey != null && moveKey.startsWith('b:') ? moveKey.substring(2) : null);
    }
    await removeExtraGroup(groupId,
        moveTo: moveKey != null && moveKey.startsWith('g:') ? moveKey.substring(2) : null,
        moveToBase: moveKey != null && moveKey.startsWith('b:') ? moveKey.substring(2) : null);
  }

  Widget _deleteMove(ExtraLayout l, String groupId) {
    final g = l.group(groupId);
    final options = [for (final (k, _) in kExtraSections) 'b:$k', for (final s in l.customSections) if (s.id != groupId) 'g:${s.id}'];
    return MenuSheetFrame(
      storageKey: _step,
      head: SheetHead(
        title: 'Apagar ${g?.name ?? 'a secção'}?',
        subtitle: 'Tem ${_extras(_countIn(l, 'g:$groupId')).toLowerCase()}. Escolhe para que secção passam. Não dá para voltar atrás.',
        onBack: _back,
      ),
      children: [
        const MenuCaps('Os extras passam para', top: 8),
        for (final k in options)
          SnappyTap(
            onTap: () => setState(() => _moveTo = k),
            semanticLabel: _labelOf(l, k),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
              child: Row(children: [
                Expanded(child: Text(_labelOf(l, k), style: kMenuName)),
                CheckCircle(on: _moveTo == k),
              ]),
            ),
          ),
      ],
      bottom: Row(children: [
        Expanded(child: LineButton('Manter', height: 52, onPressed: _back)),
        const SizedBox(width: 12),
        Expanded(
          child: SolidButton('Apagar', danger: true, onPressed: _moveTo == null || _busy
              ? null
              : () async {
                  await _run(() => _deleteSection(l, groupId, _moveTo));
                  if (!mounted) return;
                  if (_standalone || widget.start.startsWith('edit:')) {
                    Navigator.of(context).pop();
                  } else {
                    setState(() {
                      while (_steps.length > 1 && !_steps.last.startsWith('editAll')) {
                        _steps.removeLast();
                      }
                    });
                  }
                }),
        ),
      ]),
    );
  }

  Widget _confirmStep(({String title, String body, List<(String, String)> rows, Future<void> Function() action}) c) => MenuSheetFrame(
        head: SheetHead(title: c.title, subtitle: c.body, onBack: _back),
        children: [
          if (c.rows.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
              child: Column(children: [
                for (final (i, (k, v)) in c.rows.indexed)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(border: i == c.rows.length - 1 ? null : const Border(bottom: BorderSide(color: AppTheme.sectionLine))),
                    child: Row(children: [
                      Expanded(child: Text(k, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted))),
                      const SizedBox(width: 12),
                      Flexible(child: Text(v, textAlign: TextAlign.right, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink))),
                    ]),
                  ),
              ]),
            ),
        ],
        bottom: Row(children: [
          Expanded(child: LineButton('Manter', height: 52, onPressed: _back)),
          const SizedBox(width: 12),
          Expanded(child: SolidButton('Apagar', danger: true, onPressed: _busy ? null : c.action)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final l = ref.watch(partnerExtraLayoutProvider).value;
    if (l == null) {
      return const SizedBox(height: 240, child: Center(child: CircularProgressIndicator(strokeWidth: 2)));
    }
    if (!_seeded) {
      _seeded = true;
      if (widget.start.startsWith('edit:g:')) _fields.first.text = l.group(widget.start.substring(7))?.name ?? '';
    }
    final s = _step;
    if (s == 'confirm' && _confirm != null) return _confirmStep(_confirm!);
    if (s == 'pick') return _pick(l);
    if (s == 'editAll') return _editAll(l);
    if (s.startsWith('edit:')) return _editOne(l, s.substring(5));
    if (s.startsWith('delete:')) return _deleteMove(l, s.substring(7));
    if (s == 'newSection') {
      return _nameStep(
        title: 'Nova secção',
        subtitle: 'Junta-se às Entradas, Bebidas e Sobremesas. Os clientes veem-na nos extras.',
        caps: 'Nome da secção',
        hint: 'Ex.: Petiscos para partilhar',
        note: 'Podes mudar o nome ou apagar a secção em «Menus e preços».',
        go: 'Criar secção',
        save: (n) async {
          String? id;
          await _run(() async => id = await saveExtraGroup(kind: 'section', name: n, position: l.customSections.length));
          if (id != null && _steps.contains('pick')) _on.add('g:$id');
          await _done();
        },
      );
    }
    if (s.startsWith('newPart:')) {
      final key = s.substring(8);
      return _nameStep(
        title: 'Nova parte',
        subtitle: 'Dentro de ${_labelOf(l, key)}. Arruma os extras (p.ex. Vinhos, Cervejas).',
        caps: 'Nome da parte',
        hint: 'Ex.: Vinhos',
        go: 'Criar parte',
        save: (n) async {
          String? id;
          await _run(() async => id = await saveExtraGroup(
                kind: 'part',
                base: key.startsWith('b:') ? key.substring(2) : null,
                parentId: key.startsWith('g:') ? key.substring(2) : null,
                name: n,
                position: _partsOfKey(l, key).length,
              ));
          if (id != null && _steps.contains('pick')) {
            _on.remove(key);
            _on.add('g:$id');
            _open.add(key);
          }
          await _done();
        },
      );
    }
    if (s.startsWith('editPart:')) {
      final p = l.group(s.substring(9));
      if (p == null) return _pick(l);
      final sectionKey = p.base != null ? 'b:${p.base}' : 'g:${p.parentId}';
      return _nameStep(
        title: p.name,
        subtitle: 'Parte de ${_labelOf(l, sectionKey)}.',
        caps: 'Nome da parte',
        hint: 'Ex.: Vinhos',
        go: 'Guardar',
        deleteLabel: 'Apagar parte',
        delete: () async => _askDeletePart(l, sectionKey, p, backAfter: 2),
        save: (n) async {
          if (n != p.name) await _run(() => saveExtraGroup(id: p.id, kind: 'part', name: n).then((_) {}));
          await _done();
        },
      );
    }
    return _pick(l);
  }
}
