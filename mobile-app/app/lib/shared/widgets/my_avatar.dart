import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/auth_controller.dart';
import 'v2_kit.dart' show V2Avatar;

/// A minha foto 36, redonda e com a sombra curta das pessoas, no topo do
/// Explorar e dos Parceiros (mockups 2026-12-27).
class MyAvatar36 extends ConsumerWidget {
  const MyAvatar36({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(authControllerProvider.select((s) => s.profile));
    final name = profile?.fullName ?? '';
    return Container(
      decoration: const BoxDecoration(shape: BoxShape.circle, boxShadow: [
        BoxShadow(color: Color(0x1A171713), blurRadius: 3, offset: Offset(0, 1)),
        BoxShadow(color: Color(0x1F171713), blurRadius: 10, offset: Offset(0, 4)),
      ]),
      child: V2Avatar(name.isEmpty ? '?' : name, size: 36, imageUrl: profile?.avatarUrl, flat: true),
    );
  }
}
