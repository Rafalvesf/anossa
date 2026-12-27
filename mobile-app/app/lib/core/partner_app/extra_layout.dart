import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';
import '../supabase/supabase_config.dart';

/// Onde está cada extra de um restaurante (269): as secções fixas
/// (Entradas, Bebidas, Sobremesas), as secções que o restaurante cria e as
/// partes de cada uma. Usado em «Menus e preços», na página do restaurante
/// e nos popups de escolher extras.
class ExtraLayout {
  final List<ServiceExtra> extras;
  final List<ExtraGroup> groups;
  final List<ExtraPlacement> placements;
  const ExtraLayout({required this.extras, this.groups = const [], this.placements = const []});

  static String baseLabel(String base) =>
      kExtraSections.firstWhere((s) => s.$1 == base, orElse: () => (base, 'Outros')).$2;

  ExtraGroup? group(String? id) {
    if (id == null) return null;
    for (final g in groups) {
      if (g.id == id) return g;
    }
    return null;
  }

  /// As secções criadas (não as partes), pela ordem do restaurante.
  List<ExtraGroup> get customSections => [for (final g in groups) if (!g.isPart) g];

  /// As partes de uma secção fixa ([base]) ou criada ([sectionId]).
  List<ExtraGroup> partsOf({String? base, String? sectionId}) => [
        for (final g in groups)
          if (g.isPart && ((base != null && g.base == base) || (sectionId != null && g.parentId == sectionId))) g,
      ];

  List<ExtraPlacement> placementsOf(String extraId) {
    final own = [for (final p in placements) if (p.extraId == extraId) p];
    if (own.isNotEmpty) return own;
    // Antes do 269 (ou um extra sem sítio): a coluna `section` de sempre.
    final e = extras.where((x) => x.id == extraId).firstOrNull;
    if (e != null && kExtraSections.any((s) => s.$1 == e.section)) return [ExtraPlacement(extraId: extraId, base: e.section)];
    return const [];
  }

  /// «Bebidas», «Bebidas › Vinhos», «Petiscos para partilhar».
  String placementLabel(ExtraPlacement p) {
    if (p.base != null) return baseLabel(p.base!);
    final g = group(p.groupId);
    if (g == null) return 'Outros';
    if (!g.isPart) return g.name;
    final parent = g.base != null ? baseLabel(g.base!) : (group(g.parentId)?.name ?? '');
    return parent.isEmpty ? g.name : '$parent › ${g.name}';
  }

  String sectionLabelOf(String extraId) {
    final ps = placementsOf(extraId);
    if (ps.isEmpty) return 'Sem secção';
    return ps.map(placementLabel).join(', ');
  }

  /// O IVA que a secção pede (bebidas 23 %, o resto 13 %).
  double vatForPlacements(List<ExtraPlacement> ps) {
    for (final p in ps) {
      final base = p.base ?? group(p.groupId)?.base;
      if (base == 'drinks') return 23;
    }
    return 13;
  }

  /// A coluna `section` antiga (258), para quem ainda a lê: a primeira
  /// secção fixa onde está, ou 'other'.
  String legacySection(List<ExtraPlacement> ps) {
    for (final p in ps) {
      final base = p.base ?? group(p.groupId)?.base;
      if (base != null) return base;
    }
    return 'other';
  }

  bool _inSection(ExtraPlacement p, {String? base, String? sectionId}) {
    if (base != null) {
      if (p.base == base) return true;
      final g = group(p.groupId);
      return g != null && g.isPart && g.base == base;
    }
    if (p.groupId == sectionId) return true;
    final g = group(p.groupId);
    return g != null && g.isPart && g.parentId == sectionId;
  }

  /// As secções por ordem, com os extras soltos e os de cada parte.
  /// [hideEmpty]: as vazias (também as fixas) não aparecem — o que os
  /// clientes veem.
  List<ExtraSectionView> sections({bool hideEmpty = false}) {
    ExtraSectionView build({String? base, ExtraGroup? section}) {
      final sectionId = section?.id;
      final parts = partsOf(base: base, sectionId: sectionId);
      final loose = <ServiceExtra>[];
      final byPart = {for (final p in parts) p.id: <ServiceExtra>[]};
      for (final e in extras) {
        final ps = placementsOf(e.id).where((p) => _inSection(p, base: base, sectionId: sectionId)).toList();
        if (ps.isEmpty) continue;
        final whole = ps.any((p) => (base != null && p.base == base) || (sectionId != null && p.groupId == sectionId));
        if (whole) {
          loose.add(e);
          continue;
        }
        for (final p in ps) {
          byPart[p.groupId]?.add(e);
        }
      }
      return ExtraSectionView(
        base: base,
        group: section,
        label: base != null ? baseLabel(base) : section!.name,
        loose: loose,
        parts: [for (final p in parts) (p, byPart[p.id] ?? const <ServiceExtra>[])],
      );
    }

    final out = <ExtraSectionView>[
      for (final (k, _) in kExtraSections) build(base: k),
      for (final g in customSections) build(section: g),
    ];
    // Extras sem sítio nenhum (não devia acontecer depois do 269).
    final placed = {for (final s in out) ...s.all.map((e) => e.id)};
    final orphans = [for (final e in extras) if (!placed.contains(e.id)) e];
    if (orphans.isNotEmpty) out.add(ExtraSectionView(label: 'Outros', loose: orphans, parts: const []));
    return hideEmpty ? out.where((s) => s.all.isNotEmpty).toList() : out;
  }
}

class ExtraSectionView {
  final String? base; // secção fixa
  final ExtraGroup? group; // secção criada
  final String label;
  final List<ServiceExtra> loose;
  final List<(ExtraGroup, List<ServiceExtra>)> parts;
  const ExtraSectionView({this.base, this.group, required this.label, required this.loose, required this.parts});

  bool get fixed => base != null;

  List<ServiceExtra> get all {
    final seen = <String>{};
    return [
      for (final e in [...loose, for (final p in parts) ...p.$2])
        if (seen.add(e.id)) e,
    ];
  }
}

/// As secções e partes de um restaurante e onde estão os extras dele, para
/// quem vê a página (os clientes). Vazio antes do 269.
final partnerExtraStructureProvider =
    FutureProvider.family<(List<ExtraGroup>, List<ExtraPlacement>), String>((ref, partnerId) async {
  try {
    final g = await supabase
        .from('partner_extra_groups')
        .select()
        .eq('partner_id', partnerId)
        .order('position', ascending: true)
        .order('created_at', ascending: true);
    final p = await supabase
        .from('partner_extra_placements')
        .select('extra_id, base, group_id, partner_service_extras!inner(partner_id)')
        .eq('partner_service_extras.partner_id', partnerId);
    return (g.map(ExtraGroup.fromRow).toList(), p.map(ExtraPlacement.fromRow).toList());
  } catch (_) {
    return (const <ExtraGroup>[], const <ExtraPlacement>[]);
  }
});
