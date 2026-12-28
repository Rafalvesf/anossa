import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/chat/chat_helpers.dart';
import '../../../shared/hero_icons.dart';
import '../../../shared/widgets/island_sheet.dart';
import '../../../shared/widgets/snappy_tap.dart';
import 'package:copo_dagua_app/shared/widgets/press_scale.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/v2_kit.dart' show V2Avatar;
import '../../../shared/widgets/export_card.dart';
import '../../../core/exports/exports.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/pay_alert_card.dart';
import '../../../shared/widgets/section_frame.dart';
import '../../../shared/text_case.dart';
import 'couple_bookings_screen.dart' show ReviewAction, cancelCoupleBookingFlow;
import '../../../core/home/home_providers.dart';
import '../../../core/event/event_controller.dart';
import '../../../shared/money.dart';
import '../../payments/booking_extras_sheet.dart';
import '../../../core/payments/payments.dart' show payDay;
import '../../../core/payments/payment_receipt.dart';
import '../../../shared/widgets/dispute_card.dart';
import '../../../core/bookings/hire_privacy.dart';

/// Detalhes de uma reserva (o organizador) — no desenho das páginas do
/// evento (DESIGN.md §6.7, pedido 2026-11-23): seta preta fixa, título 28
/// com o parceiro, o resumo branco do que está pago, os pagamentos por
/// fazer em aviso (abrem os popups de pagar) e cada bloco numa moldura.
/// A avaliação (pedido antigo: «editar as reviews no local das reservas»)
/// continua aqui, com [ReviewAction].
class CoupleBookingDetailScreen extends ConsumerWidget {
  final CoupleBooking booking;

  const CoupleBookingDetailScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fee = (ref.watch(organizerFeeConfigProvider).value ?? const FeeConfig()).effectivePct(booking.amount);
    String money(double v) => euros(amountWithCommission(v, fee), cents: true);
    final date = booking.serviceDate;
    final dateLabel = '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    final events = ref.watch(eventControllerProvider).events;
    final eventName = [
      for (final w in events)
        if (w.id == booking.eventId) capFirst(w.displayNames),
    ].firstOrNull;
    final needsFinal = booking.pendingFinalPaymentId != null;
    final paid = booking.amount <= 0 ? 0.0 : (booking.paidAmount / booking.amount).clamp(0.0, 1.0).toDouble();

    // Pagamentos por fazer (o sinal / pagamento único e o restante).
    final toPay = <(String, String, double, DateTime?, bool, DateTime?)>[
      if (booking.pendingDepositPaymentId != null)
        (
          booking.pendingDepositPaymentId!,
          booking.depositIsFull ? 'Pagamento' : 'Sinal',
          booking.depositAmount ?? 0,
          booking.pendingDepositDueAt,
          booking.depositOpen,
          booking.depositOpensAt,
        ),
      if (booking.pendingFinalPaymentId != null)
        (
          booking.pendingFinalPaymentId!,
          'Restante',
          booking.finalPaymentAmount ?? 0,
          booking.finalPaymentDueAt,
          booking.finalPaymentOpen,
          booking.finalPaymentOpensAt,
        ),
    ];

    final statusText = needsFinal ? 'Falta pagar o restante' : booking.status.label;
    final statusKind = switch (booking.status) {
      BookingStatus.confirmado || BookingStatus.concluido => needsFinal ? KitTagKind.pending : KitTagKind.green,
      BookingStatus.recusado => KitTagKind.urgent,
      _ => KitTagKind.pending,
    };

    const wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    const mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];
    String day(DateTime d) => '${wd[d.weekday - 1]} ${d.day} ${mo[d.month - 1]}';
    String hm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    final local = date.toLocal();
    final hasTime = local.hour != 0 || local.minute != 0;
    final when = '${day(local)}${hasTime ? ' ${hm(local)}' : ''}';
    final people = booking.people;
    final cancelled = booking.status == BookingStatus.recusado;
    // Os 4 passos (28a): Pedido, Aceite, Pago, Confirmado.
    final accepted = booking.status != BookingStatus.novo && !cancelled;
    final isPaid = booking.amount > 0 && booking.remainingAmount <= 0.005;
    final confirmed = booking.status == BookingStatus.confirmado || booking.status == BookingStatus.concluido;
    final steps = [('Pedido', true), ('Aceite', accepted), ('Pago', isPaid || booking.paidAmount > 0), ('Confirmado', confirmed)];
    final (pillText, pillBg, pillFg) = cancelled
        ? (booking.status.label, const Color(0xFFF8E4DF), const Color(0xFF9A3B27))
        : confirmed && !needsFinal
            ? (booking.status.label, const Color(0xFFE2EDE5), const Color(0xFF263B2D))
            : (statusText, const Color(0xFFFDF1DC), const Color(0xFF8A5A00));
    final payments = ref.watch(myBookingPaymentsProvider(booking.id)).value ?? const [];
    final canCancel = booking.status == BookingStatus.aceite || booking.status == BookingStatus.confirmado;

    return GradientScaffold(
      background: AppBackground.subtle,
      body: ScrollBackView(
        builder: (context, scroll) => ListView(
          controller: scroll,
          padding: EdgeInsets.fromLTRB(
              AppTheme.screenMargin, MediaQuery.paddingOf(context).top + 12, AppTheme.screenMargin, 60),
          children: [
            const KitHeader(),
            // O restaurante em cima (28a): logótipo 52, nome 16, dia e pessoas.
            Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: SizedBox(width: 52, height: 52, child: booking.partnerLogoUrl == null ? Container(color: AppTheme.inset) : Image.network(booking.partnerLogoUrl!, fit: BoxFit.cover, errorBuilder: (_, _, _) => Container(color: AppTheme.inset))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(capFirst(booking.partnerName), maxLines: 1, overflow: TextOverflow.ellipsis, style: _name16),
                  Text([when, if (people != null) '$people ${people == 1 ? 'pessoa' : 'pessoas'}'].join(', '), style: _meta13),
                ]),
              ),
            ]),
            KitTitle('A reserva', subtitle: [if (eventName != null) eventName, 'tu organizas'].join(', ')),
            const SizedBox(height: 14),
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: pillBg, borderRadius: BorderRadius.circular(4)),
                child: Text(pillText, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: pillFg)),
              ),
              if (booking.confirmedAt != null && confirmed) ...[
                const SizedBox(width: 8),
                Text('Confirmada a ${booking.confirmedAt!.day} ${mo[booking.confirmedAt!.month - 1]}', style: _meta13),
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
            if (toPay.isNotEmpty) ...[
              _caps('Para fazer (${toPay.length})'),
              for (final (i, (id, what, amount, due, open, opensAt)) in toPay.indexed) ...[
                if (i > 0) const SizedBox(height: 10),
                PayAlertCard(
                  lead: V2Avatar(booking.partnerName, size: 48, imageUrl: booking.partnerLogoUrl),
                  title: what,
                  sub: booking.partnerName,
                  amount: money(amount),
                  due: open ? due : null,
                  dueText: open ? null : 'Paga-se a partir de ${payDay(opensAt!)}',
                  onTap: open
                      ? () async {
                          await payBookingFlow(context, ref, paymentId: id, bookingId: booking.id, partnerName: booking.partnerName);
                          ref.invalidate(coupleBookingsProvider);
                        }
                      : () {},
                ),
              ],
            ],
            _caps('A reserva'),
            _Row('Dia', '${day(local)}${hasTime ? ', ${hm(local)}' : ''}'),
            if (people != null) _Row('Pessoas', '$people'),
            if (booking.payerMode != null) _Row('Quem paga', booking.eachPays ? 'Cada um paga o seu' : 'Pagas tu'),
            if (booking.choiceDeadline != null) _Row('Pagar até', day(booking.choiceDeadline!), last: true),
            _caps('Pagamentos'),
            _Row('Total da reserva', money(booking.amount)),
            _Row('Pago', money(booking.paidAmount)),
            _Row('Por pagar', money(booking.remainingAmount), last: true),
            if (booking.eachPays) const FrameNote('Cada um paga o seu: cada convidado vê a sua parte na reserva dele.', top: 8),
            for (final p in payments) ...[
              const SizedBox(height: 12),
              FrameButton44(
                'Ver o comprovativo${payments.length > 1 ? ', ${paymentKindLabel(p.type).toLowerCase()}' : ''}',
                outlined: true,
                onTap: () => context.push('/comprovativo/${p.id}'),
              ),
            ],
            _caps('Mais'),
            if (booking.partnerId != null)
              _MoreRow(
                title: 'Mensagem',
                sub: 'Falar com ${capFirst(booking.partnerName)}',
                onTap: () => _message(context, booking),
              ),
            if (booking.partnerAddress.isNotEmpty)
              _MoreRow(
                title: 'Como chegar',
                sub: booking.partnerAddress,
                onTap: () => launchUrl(
                  Uri.parse('https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(booking.partnerAddress)}'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            _MoreRow(
              title: 'Documentos',
              sub: 'Resumo da reserva',
              onTap: () => showIslandSheet<void>(
                context: context,
                builder: (_) => Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: ExportCard(reportLabel: 'Resumo da reserva', partnerSide: false, load: () => loadSingleBookingReport(booking.id)),
                ),
              ),
            ),
            _MoreRow(
              title: 'Privacidade e ajuda',
              sub: 'Quem vê esta reserva e reportar um problema',
              onTap: () => showIslandSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    HirePrivacyCard(bookingId: booking.id, eventId: booking.eventId, isPrivate: booking.isPrivate),
                    const SizedBox(height: 12),
                    DisputeCard(bookingId: booking.id, partnerSide: false),
                  ]),
                ),
              ),
            ),
            if (booking.status == BookingStatus.concluido) ...[
              _caps('A tua avaliação'),
              ReviewAction(booking: booking),
            ],
            if (canCancel) ...[
              const SizedBox(height: 24),
              PressScale(
                child: OutlinedButton(
                  onPressed: () => cancelCoupleBookingFlow(context, ref, booking),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    side: const BorderSide(color: Color(0xFFC8553D), width: 1.5),
                    foregroundColor: const Color(0xFF9A3B27),
                    shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadius.button))),
                    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  child: const Text('Cancelar reserva'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                booking.isRestaurant
                    ? 'Tudo de volta nas 48 h depois de pagar. Depois, 20 % ficam para o restaurante.'
                    : 'Tudo de volta nas 48 h depois de pagar. Depois, aplicam-se as condições do parceiro.',
                textAlign: TextAlign.center,
                style: _meta13,
              ),
            ],
          ],
        ),
      ),
    );
  }

  static Widget _caps(String t) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 6),
        child: Text(t.toUpperCase(), style: const TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
      );

  static Future<void> _message(BuildContext context, CoupleBooking b) async {
    final partnerId = b.partnerId;
    if (partnerId == null) return;
    final router = GoRouter.of(context);
    try {
      final id = await getOrCreateConversation(eventId: b.eventId, partnerId: partnerId);
      router.push('/chat/$id',
          extra: ChatConversation(id: id, eventId: b.eventId, partnerId: partnerId, name: b.partnerName, avatarSeed: partnerId, avatarUrl: b.partnerLogoUrl));
    } catch (_) {
      router.push('/chat');
    }
  }
}

const _name16 = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink);
const _meta13 = TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted);

/// Linha do «MAIS» (28a): nome 16, frase 13 e a seta.
class _MoreRow extends StatelessWidget {
  final String title;
  final String sub;
  final VoidCallback onTap;
  const _MoreRow({required this.title, required this.sub, required this.onTap});
  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap,
        semanticLabel: title,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppTheme.line))),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: _name16),
                const SizedBox(height: 2),
                Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis, style: _meta13),
              ]),
            ),
            const Icon(Hi.chevronRight, size: 20, color: AppTheme.ink),
          ]),
        ),
      );
}

/// Linha de 48: rótulo 13 `#57534E` à esquerda, valor 14 negrito à direita.
class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool last;
  const _Row(this.label, this.value, {this.last = false});

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minHeight: 48),
        decoration: BoxDecoration(
          border: last ? null : const Border(bottom: BorderSide(color: Color(0xFFE3E3E3))),
        ),
        child: Row(children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted))),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink)),
        ]),
      );
}
