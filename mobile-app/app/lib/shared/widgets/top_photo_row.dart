import 'package:flutter/widgets.dart';

/// Linha de um menu, prato ou extra com a foto (regra do Rafael, 2027-01-02:
/// «alinha as fotografias dos menus, bebidas, sobremesas ao topo da primeira
/// linha»): a foto e o texto começam em cima, com a foto ao nível do nome
/// (2 abaixo do topo), e o que está à direita (preço, «−» / «+», pílula,
/// seta) fica ao centro da linha.
class TopPhotoRow extends StatelessWidget {
  final Widget photo;
  final Widget body;
  final List<Widget> trailing;
  final double gap;
  const TopPhotoRow({super.key, required this.photo, required this.body, this.trailing = const [], this.gap = 12});

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Align(alignment: Alignment.topCenter, child: Padding(padding: const EdgeInsets.only(top: 2), child: photo)),
          SizedBox(width: gap),
          Expanded(child: Align(alignment: Alignment.topLeft, child: body)),
          for (final t in trailing) Center(child: t),
        ]),
      );
}
