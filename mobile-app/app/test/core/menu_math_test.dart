import 'package:flutter_test/flutter_test.dart';
import 'package:copo_dagua_app/core/models/models.dart';

void main() {
  group('Margem sem IVA (42c)', () {
    test('Menu Tasca: 18 € com 13 % de IVA e 4,54 € de custo dá 71 %', () {
      final m = MarginMath.margin(18, 13, 4.54)!;
      expect(m.round(), 71);
      expect(MarginMath.gain(18, 13, 4.54), closeTo(11.39, 0.01));
    });

    test('Para 75 %, vende a 20,50 € (aos 0,50 €, com IVA)', () {
      expect(MarginMath.suggestedPrice(4.54, 13, 75), 20.5);
    });

    test('Vinho a copo: 3 € com 23 % de IVA e 1,36 € de custo dá 44 %', () {
      expect(MarginMath.margin(3, 23, 1.36)!.round(), 44);
    });

    test('Custo de uma linha: 14 €/kg × 0,180 kg = 2,52 €', () {
      const bacalhau = Ingredient(id: 'i', name: 'Bacalhau', unitPrice: 14, unit: 'kg');
      expect(MarginMath.lineCost(bacalhau, 0.18), closeTo(2.52, 0.001));
    });
  });

  group('Menus de grupo (a partir de 9, nos Lugares)', () {
    const tasca = ServicePackage(id: 'p', partnerId: 'x', name: 'Menu Tasca', price: 18, isGroup: true, groupPrice: 20);
    const soGrupos = ServicePackage(id: 'q', partnerId: 'x', name: 'Menu Grupo', price: 22, isGroup: true, groupOnly: true);

    test('8 pessoas pagam o preço de sempre, 9 o de grupo', () {
      expect(tasca.priceFor(8, 9), 18);
      expect(tasca.priceFor(9, 9), 20);
    });

    test('Sem preço de grupo, fica o de sempre', () {
      expect(soGrupos.priceFor(12, 9), 22);
    });

    test('«Só para grupos» não aparece abaixo de 9', () {
      expect(soGrupos.availableFor(8, 9), isFalse);
      expect(soGrupos.availableFor(9, 9), isTrue);
    });
  });
}
