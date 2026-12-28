import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../hero_icons.dart';
import 'snappy_tap.dart';

/// «Ver mapa» / «Ver lista» (mockups 2026-12-27): botão verde 44 a flutuar,
/// cantos 14, o ícone branco 20 e o texto 15 negrito, com a sombra da navbar.
class MapPillButton extends StatelessWidget {
  final bool list;
  final VoidCallback onTap;
  const MapPillButton({super.key, required this.onTap, this.list = false});

  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap,
        semanticLabel: list ? 'Ver lista' : 'Ver mapa',
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: ShapeDecoration(
            color: AppTheme.action,
            shadows: AppTheme.navBarShadow,
            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(AppRadius.button)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(list ? Hi.queueList : Hi.map, size: 20, color: Colors.white),
            const SizedBox(width: 8),
            Text(list ? 'Ver lista' : 'Ver mapa', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
          ]),
        ),
      );
}
