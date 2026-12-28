import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/guest_home/event_tables.dart';
import '../../../core/guest_home/guest_home_providers.dart';
import '../../../core/models/models.dart';
import '../../../core/partners/partner_providers.dart';
import '../../../core/payments/payment_receipt.dart';
import '../../../core/supabase/supabase_config.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/hero_icons.dart';
import '../../../shared/money.dart';
import '../../../shared/text_case.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/press_scale.dart';
import '../../../shared/widgets/section_frame.dart';
import '../../../shared/widgets/snappy_tap.dart';
import '../../partners/widgets/partner_cards.dart' show PartnerPhoto;

/// A minha parte numa reserva (migração 272, `my_booking_share`).
class BookingShare {
  final List<(String, double)> lines;
  final double paid;
  final double serviceFee;
  final DateTime? paidAt;
  final DateTime? fullRefundUntil;
  /// A partir daqui (24 h antes do jantar) já não há reembolso (274).
  final DateTime? noRefundFrom;
  final bool canCancel;
  const BookingShare({this.lines = const [], this.paid = 0, this.serviceFee = 0, this.paidAt, this.fullRefundUntil, this.noRefundFrom, this.canCancel = false});

  bool get noRefund => noRefundFrom != null && DateTime.now().isAfter(noRefundFrom!);
}

final myBookingShareProvider = FutureProvider.autoDispose.family<BookingShare?, String>((ref, bookingId) async {
  try {
    final r = await supabase.rpc('my_booking_share', params: {'p_booking_id': bookingId});
    if (r is! Map) return null;
    return BookingShare(
      lines: [
        for (final l in (r['lines'] as List? ?? const []).cast<Map>())
          ((l['label'] as String?) ?? 'Menu', (l['amount'] as num?)?.toDouble() ?? 0),
      ],
      paid: (r['paid'] as num?)?.toDouble() ?? 0,
      serviceFee: (r['service_fee'] as num?)?.toDouble() ?? 0,
      paidAt: DateTime.tryParse(r['paid_at'] as String? ?? '')?.toLocal(),
      fullRefundUntil: DateTime.tryParse(r['full_refund_until'] as String? ?? '')?.toLocal(),
      noRefundFrom: DateTime.tryParse(r['no_refund_from'] as String? ?? '')?.toLocal(),
      canCancel: r['can_cancel'] == true,
    );
  } catch (_) {
    // Antes da migração 272: sem a parte (a página mostra o resto).
    return null;
  }
});

const _wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const _mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];
String _day(DateTime d) => '${_wd[d.weekday - 1]} ${d.day} ${_mo[d.month - 1]}';
String _hm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

/// «A tua reserva» do convidado (mockup 28b, 2026-12-27): o restaurante em
/// cima, «A tua reserva» 28 e o evento, o estado com os 4 passos, A TUA PARTE
/// (cada menu e extra, «Pagaste» e «Inclui X € de taxa de serviço»), «Ver o
/// comprovativo», MAIS (o teu menu, mensagem, como chegar) e «Cancelar a minha
/// parte» com a nota do prazo. Os outros vão na mesma.
class GuestBookingScreen extends ConsumerWidget {
  final String eventId;
  final String bookingId;
  const GuestBookingScreen({super.key, required this.eventId, required this.bookingId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final table = (ref.watch(myEventTablesProvider(eventId)).value ?? const <EventTable>[]).where((t) => t.bookingId == bookingId).firstOrNull;
    final share = ref.watch(myBookingShareProvider(bookingId)).value;
    final partner = table == null ? null : ref.watch(partnerByIdProvider(table.partnerId)).value;
    final event = (ref.watch(guestEventsProvider).value ?? const <GuestEvent>[]).where((e) => e.eventId == eventId).firstOrNull;
    final payments = ref.watch(myBookingPaymentsProvider(bookingId)).value ?? const [];
    final host = event == null ? null : capFirst(event.partnerName1.split(' ').first);

    final date = table?.eventDate?.toLocal();
    final hasTime = date != null && (date.hour != 0 || date.minute != 0);
    final when = date == null ? '' : '${_day(date)}${hasTime ? ' ${_hm(date)}' : ''}';
    final paid = (share?.paid ?? 0) > 0;
    final steps = [('Pedido', true), ('Aceite', true), ('Pago', paid), ('Confirmado', paid)];
    final address = [partner?.location.split(', ').first ?? ''].where((s) => s.isNotEmpty).join(', ');

    return GradientScaffold(
      background: AppBackground.subtle,
      body: ScrollBackView(
        builder: (context, scroll) => ListView(
          controller: scroll,
          padding: EdgeInsets.fromLTRB(AppTheme.screenMargin, MediaQuery.paddingOf(context).top + 12, AppTheme.screenMargin, 60),
          children: [
            const KitHeader(),
            // O restaurante em cima: logótipo 52, nome 16 e «dia hora, vais com…».
            Row(children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: partner == null ? const ColoredBox(color: AppTheme.inset) : PartnerPhoto(partner, iconSize: 16),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(capFirst(table?.partnerName ?? ''), maxLines: 1, overflow: TextOverflow.ellipsis, style: _name16),
                  Text([when, if ((table?.menuPeople ?? 1) > 1) 'vais com mais ${(table!.menuPeople! - 1)}'].where((s) => s.isNotEmpty).join(', '), style: _meta13),
                ]),
              ),
            ]),
            KitTitle('A tua reserva', subtitle: [if (event != null) capFirst(event.displayNames), if (host != null) 'da $host'].join(', ')),
            const SizedBox(height: 14),
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: paid ? const Color(0xFFE2EDE5) : const Color(0xFFFDF1DC), borderRadius: BorderRadius.circular(4)),
                child: Text(paid ? 'Paga' : 'Por pagar',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: paid ? const Color(0xFF263B2D) : const Color(0xFF8A5A00))),
              ),
              if (share?.paidAt != null) ...[
                const SizedBox(width: 8),
                Text('Pagaste a ${share!.paidAt!.day} ${_mo[share.paidAt!.month - 1]}', style: _meta13),
              ],
            ]),
            const SizedBox(height: 12),
            Row(children: [
              for (final (i, (label, done)) in steps.indexed) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(height: 4, decoration: BoxDecoration(color: done ? AppTheme.action : const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(2))),
                    const SizedBox(height: 6),
                    Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: done ? const Color(0xFF263B2D) : AppTheme.inkMuted)),
                  ]),
                ),
              ],
            ]),
            _caps('A tua parte'),
            for (final (label, amount) in share?.lines ?? const <(String, double)>[]) _Row(label, euros(amount, cents: true)),
            _Row('Pagaste', euros(share?.paid ?? 0, cents: true), last: true),
            if ((share?.serviceFee ?? 0) > 0) FrameNote('Inclui ${euros(share!.serviceFee, cents: true)} de taxa de serviço.', top: 8),
            for (final p in payments) ...[
              const SizedBox(height: 12),
              FrameButton44(
                'Ver o comprovativo${payments.length > 1 ? ', ${paymentKindLabel(p.type).toLowerCase()}' : ''}',
                outlined: true,
                onTap: () => context.push('/comprovativo/${p.id}'),
              ),
            ],
            _caps('Mais'),
            if (table != null)
              _MoreRow(
                title: 'O teu menu',
                sub: table.choiceDeadline == null ? 'Ver o menu' : 'Trocas até ${_day(table.choiceDeadline!.toLocal())} ${_hm(table.choiceDeadline!.toLocal())}',
                onTap: () => context.push('/guest-home/$eventId'),
              ),
            if (event != null)
              _MoreRow(
                title: 'Mensagem',
                sub: 'Falar com ${host ?? 'os anfitriões'}',
                onTap: () => context.push('/guest-home/$eventId'),
              ),
            if (address.isNotEmpty)
              _MoreRow(
                title: 'Como chegar',
                sub: address,
                onTap: () => launchUrl(
                  Uri.parse('https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent('${table?.partnerName ?? ''} $address')}'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            if (share?.canCancel ?? false) ...[
              const SizedBox(height: 24),
              PressScale(
                child: OutlinedButton(
                  onPressed: () => _cancel(context, ref, share!),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    side: const BorderSide(color: Color(0xFF9A3B27), width: 1.5),
                    foregroundColor: const Color(0xFF9A3B27),
                    shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadius.button))),
                    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  child: const Text('Cancelar a minha parte'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                [
                  if (share!.noRefund)
                    'A menos de 24 h do jantar já não há reembolso.'
                  else ...[
                    if (share.fullRefundUntil != null && DateTime.now().isBefore(share.fullRefundUntil!))
                      'Tudo de volta até ${_day(share.fullRefundUntil!)} ${_hm(share.fullRefundUntil!)} (48 h depois de pagar).',
                    'Depois, 20 % ficam para o restaurante; a menos de 24 h do jantar já não há reembolso.',
                  ],
                  if (host != null) 'A $host e os outros vão na mesma.' else 'Os outros vão na mesma.',
                ].join(' '),
                textAlign: TextAlign.center,
                style: _meta13,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref, BookingShare share) async {
    final full = !share.noRefund && share.fullRefundUntil != null && DateTime.now().isBefore(share.fullRefundUntil!);
    final keep = full ? 0.0 : (share.paid - share.serviceFee) * (share.noRefund ? 1 : 0.2);
    final back = full ? share.paid : (share.paid - share.serviceFee - keep).clamp(0, double.infinity).toDouble();
    final ok = await showIslandSheet<bool>(
      context: context,
      builder: (context) => _CancelShareSheet(paid: share.paid, keep: keep, back: back, full: full),
    );
    if (ok != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    try {
      await supabase.rpc('cancel_my_share', params: {'p_booking_id': bookingId});
      try {
        await supabase.functions.invoke('refund-cancelled-booking', body: {'booking_id': bookingId, 'share': true});
      } catch (_) {}
      ref.invalidate(myEventTablesProvider(eventId));
      ref.invalidate(myBookingShareProvider(bookingId));
      messenger.showSnackBar(const SnackBar(content: Text('Cancelaste a tua parte.')));
      router.pop();
    } catch (_) {
      messenger.showSnackBar(const SnackBar(content: Text('Não foi possível cancelar. Tenta outra vez ou fala com a equipa.')));
    }
  }
}

/// Popup de cancelar a minha parte (mockup 28): as contas e «Manter» +
/// «Cancelar a minha parte».
class _CancelShareSheet extends StatelessWidget {
  final double paid;
  final double keep;
  final double back;
  final bool full;
  const _CancelShareSheet({required this.paid, required this.keep, required this.back, required this.full});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(AppTheme.screenMargin, 16, AppTheme.screenMargin, 20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Cancelar a tua parte?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          const SizedBox(height: 2),
          Text('Recebes ${euros(back, cents: true)} de volta. Os outros vão na mesma.', style: _meta13),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
            child: Column(children: [
              _Row('Pago', euros(paid, cents: true)),
              if (!full) _Row(back <= 0 ? 'Para o restaurante (a menos de 24 h)' : 'Para o restaurante (20 %)', euros(keep, cents: true)),
              if (!full) const _Row('Taxa de serviço', 'Não volta'),
              _Row('Recebes de volta', euros(back, cents: true), last: true),
            ]),
          ),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(
              child: PressScale(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  child: const Text('Manter'),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: PressScale(
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), backgroundColor: const Color(0xFF9A3B27)),
                  child: const Text('Cancelar'),
                ),
              ),
            ),
          ]),
        ]),
      );
}

Widget _caps(String t) => Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 6),
      child: Text(t.toUpperCase(), style: const TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
    );

const _name16 = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink);
const _meta13 = TextStyle(fontSize: 13, color: AppTheme.inkMuted);

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool last;
  const _Row(this.label, this.value, {this.last = false});

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minHeight: 44),
        decoration: BoxDecoration(border: last ? null : const Border(bottom: BorderSide(color: AppTheme.line))),
        child: Row(children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted))),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink)),
        ]),
      );
}

class _MoreRow extends StatelessWidget {
  final String title;
  final String sub;
  final VoidCallback onTap;
  const _MoreRow({required this.title, required this.sub, required this.onTap});

  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(title, style: _name16),
                Text(sub, style: _meta13),
              ]),
            ),
            const Icon(Hi.chevronRight, size: 20, color: AppTheme.ink),
          ]),
        ),
      );
}
