import 'package:copo_dagua_app/core/models/models.dart';
import 'package:copo_dagua_app/core/partner_app/extra_layout.dart';
import 'package:copo_dagua_app/features/partner_profile/menus/cost_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const vinho = ServiceExtra(id: 'vinho', partnerId: 'p', name: 'Vinho da casa, copo', price: 3, section: 'drinks');
  const pao = ServiceExtra(id: 'pao', partnerId: 'p', name: 'Pão e azeitonas', price: 2.5, section: 'starters');
  const tabua = ServiceExtra(id: 'tabua', partnerId: 'p', name: 'Tábua de queijos', price: 12, section: 'other');
  const vinhos = ExtraGroup(id: 'vinhos', partnerId: 'p', kind: 'part', base: 'drinks', name: 'Vinhos');
  const petiscos = ExtraGroup(id: 'petiscos', partnerId: 'p', kind: 'section', name: 'Petiscos para partilhar');
  final layout = ExtraLayout(
    extras: const [vinho, pao, tabua],
    groups: const [vinhos, petiscos],
    placements: const [
      ExtraPlacement(extraId: 'vinho', groupId: 'vinhos'),
      ExtraPlacement(extraId: 'pao', base: 'starters'),
      ExtraPlacement(extraId: 'tabua', groupId: 'petiscos'),
    ],
  );

  test('secções: as fixas, as criadas e as partes', () {
    final s = layout.sections();
    expect([for (final x in s) x.label], ['Entradas', 'Bebidas', 'Sobremesas', 'Petiscos para partilhar']);
    final bebidas = s[1];
    expect(bebidas.loose, isEmpty);
    expect(bebidas.parts.single.$1.name, 'Vinhos');
    expect(bebidas.parts.single.$2.single.id, 'vinho');
    expect(layout.sections(hideEmpty: true).map((x) => x.label), isNot(contains('Sobremesas')));
    expect(layout.sectionLabelOf('vinho'), 'Bebidas › Vinhos');
    expect(layout.inDrinks(layout.placementsOf('vinho')), isTrue);
    expect(layout.inDrinks(layout.placementsOf('tabua')), isFalse);
    expect(restaurantVat('continente'), 13);
    expect(restaurantVat('continente', full: true), 23);
    expect(restaurantVat('madeira', full: true), 22);
    expect(restaurantVat('acores'), 9);
    expect(vatRegionOf(postalCode: '9000-123'), 'madeira');
    expect(vatRegionOf(postalCode: '9500-001'), 'acores');
    expect(vatRegionOf(postalCode: '1100-001'), 'continente');
    expect(vatRegionOf(region: 'Região Autónoma dos Açores'), 'acores');
    expect(layout.legacySection(layout.placementsOf('vinho')), 'drinks');
    expect(layout.legacySection(layout.placementsOf('tabua')), 'other');
  });

  test('vem incluído: o extra, a secção fixa toda e o inclui também só nos grupos', () {
    const links = [
      PackageLink(id: '1', packageId: 'tasca', relation: 'includes', base: 'drinks'),
      PackageLink(id: '2', packageId: 'tasca', relation: 'group_includes', extraId: 'pao'),
      PackageLink(id: '3', packageId: 'crianca', relation: 'includes', groupId: 'petiscos'),
    ];
    expect(layout.includedIn('vinho', 'tasca', links), isTrue); // parte de Bebidas
    expect(layout.includedIn('pao', 'tasca', links), isFalse);
    expect(layout.includedIn('pao', 'tasca', links, isGroup: true), isTrue);
    expect(layout.includedIn('tabua', 'crianca', links), isTrue);
    expect(layout.includedIn('vinho', 'crianca', links), isFalse);
  });

  test('o menu como os clientes o veem junta os nomes ligados', () {
    const pkg = ServicePackage(id: 'tasca', partnerId: 'p', name: 'Menu Tasca', price: 18, includes: ['Prato do dia'], excludes: 'Café');
    const links = [
      PackageLink(id: '1', packageId: 'tasca', relation: 'includes', extraId: 'vinho'),
      PackageLink(id: '2', packageId: 'tasca', relation: 'excludes', base: 'desserts'),
    ];
    final r = layout.resolveForClients(pkg, links);
    expect(r.includes, ['Prato do dia', 'Vinho da casa, copo']);
    expect(r.excludes, 'Café, Sobremesas');
    expect(r.price, 18);
  });

  test('preço de grupo e «só para grupos»', () {
    const pkg = ServicePackage(id: 'x', partnerId: 'p', name: 'Petiscos', price: 22, priceUnit: 'person', isGroup: true, groupOnly: true, groupPrice: 20);
    expect(pkg.availableFor(8, 9), isFalse);
    expect(pkg.pricedFor(9, 9).price, 20);
    expect(pkg.pricedFor(9, 9).priceUnit, 'person');
  });

  test('quantidades do custo', () {
    expect(parseQty('kg', '180 g'), closeTo(0.18, 1e-9));
    expect(parseQty('kg', '0,5 kg'), 0.5);
    expect(parseQty('l', '30 ml'), closeTo(0.03, 1e-9));
    expect(parseQty('un', '1/5'), closeTo(0.2, 1e-9));
    expect(parseQty('un', 'abc'), isNull);
    expect(qtyLabel('kg', 0.18), '180 g');
    expect(qtyLabel('l', 0.03), '30 ml');
    expect(qtyLabel('un', 0.2), '1/5');
    expect(qtyLabel('un', 1), '1');
    const lines = [CostLine(name: 'Bacalhau', unitPrice: 14, unit: 'kg', qty: 0.18)];
    expect(costOf(lines), closeTo(2.52, 1e-9));
    // Menu Tasca (42c): 4,54 € por dose e 71 %.
    const tasca = [
      CostLine(name: 'Bacalhau', unitPrice: 14, unit: 'kg', qty: 0.18),
      CostLine(name: 'Batata', unitPrice: 0.9, unit: 'kg', qty: 0.2),
      CostLine(name: 'Azeite', unitPrice: 7.5, unit: 'l', qty: 0.03),
      CostLine(name: 'Ovo', unitPrice: 0.25, unit: 'un', qty: 1),
      CostLine(name: 'Vinho', unitPrice: 6.8, unit: 'un', qty: 0.2),
    ];
    expect(costOf(tasca), closeTo(4.54, 1e-9));
    expect(costSummary(tasca, 18, 13), '4,54\u00A0€ por dose, 71 %');
    expect(eurosCents(0.225), '0,23\u00A0€');
  });

  test('tipo de bebida: sugestão pelo nome e IVA', () {
    expect(suggestDrinkKind('Vinho da casa, copo'), 'alcohol');
    expect(suggestDrinkKind('Jarro de sangria'), 'alcohol');
    expect(suggestDrinkKind('Coca-Cola'), 'soft');
    expect(suggestDrinkKind('Ice Tea de limão'), 'soft');
    expect(suggestDrinkKind('Água das Pedras'), 'other');
    expect(suggestDrinkKind('Sumo de laranja natural'), 'other');
    expect(suggestDrinkKind('Bica'), isNull);
    const vinho = ServiceExtra(id: 'v', partnerId: 'p', name: 'Vinho', price: 3, drinkKind: 'alcohol');
    const cola = ServiceExtra(id: 'c', partnerId: 'p', name: 'Cola', price: 2, drinkKind: 'soft');
    const agua = ServiceExtra(id: 'a', partnerId: 'p', name: 'Água', price: 1, drinkKind: 'other');
    expect(vinho.fullVat && cola.fullVat, isTrue);
    expect(agua.fullVat, isFalse);
    expect(restaurantVat('continente', full: cola.fullVat), 23);
    expect(restaurantVat('madeira', full: agua.fullVat), 12);
  });
}
