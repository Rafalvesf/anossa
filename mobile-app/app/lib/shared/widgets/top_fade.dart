import 'package:flutter/material.dart';

/// O esbatido branco 40 por baixo das barras do topo (pedido do Rafael,
/// 2026-12-27: «aplica o gradient depois de todas as top navbars, para não
/// ficar com um corte seco»): 8 brancos e depois a desvanecer, por cima da
/// lista ou do conteúdo que passa por baixo. Não apanha toques.
class TopFade extends StatelessWidget {
  final double height;
  const TopFade({super.key, this.height = 40});
  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: SizedBox(
          height: height,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Colors.white, Color(0x00FFFFFF)],
                stops: [0, 0.2, 1],
              ),
            ),
          ),
        ),
      );
}
