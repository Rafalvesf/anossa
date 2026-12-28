import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../supabase/supabase_config.dart';

/// Comprovativo de um pagamento (migração 271, mockups 41h e 41h′): o que
/// quem pagou pagou na À Nossa!. Não é uma fatura: a da refeição é do
/// restaurante e a da taxa de serviço sai do InvoiceXpress.
class PaymentReceipt {
  final String id;
  final String type;
  final double amount;
  final double? serviceFee;
  final DateTime? paidAt;
  final String status;
  final double refunded;
  final String reference;
  final String? nif;
  final String payerName;
  final String partnerName;
  final String? partnerLogo;
  final String partnerAddress;
  final DateTime? eventDate;
  final int? people;

  /// A fatura da taxa de serviço: 'issued' com o número e o link, ou outro
  /// estado (por sair, falhou, sem taxa).
  final String? feeInvoiceStatus;
  final String? feeInvoiceNumber;
  final String? feeInvoiceUrl;

  const PaymentReceipt({
    required this.id,
    required this.type,
    required this.amount,
    this.serviceFee,
    this.paidAt,
    required this.status,
    this.refunded = 0,
    required this.reference,
    this.nif,
    this.payerName = '',
    required this.partnerName,
    this.partnerLogo,
    this.partnerAddress = '',
    this.eventDate,
    this.people,
    this.feeInvoiceStatus,
    this.feeInvoiceNumber,
    this.feeInvoiceUrl,
  });

  /// O que se pagou ao todo (a refeição e a taxa de serviço, quando se sabe).
  double get total => amount + (serviceFee ?? 0);

  String get kindLabel => switch (type) {
        'deposit' => 'Sinal',
        'final_payment' => 'O resto',
        'guest_share' => 'A tua parte',
        _ => 'Pagamento',
      };

  factory PaymentReceipt.fromJson(Map<String, dynamic> j) {
    final inv = j['fee_invoice'] as Map?;
    // NIF: o escolhido ao pagar; sem escolha, o da conta; «Sem NIF», nenhum.
    final choice = j['invoice_nif_choice'] as String?;
    final nif = choice == 'none' ? null : (j['invoice_nif'] as String?) ?? (choice == null ? j['account_nif'] as String? : null);
    return PaymentReceipt(
      id: j['id'] as String,
      type: '${j['type'] ?? ''}',
      amount: (j['amount'] as num?)?.toDouble() ?? 0,
      serviceFee: (j['service_fee'] as num?)?.toDouble(),
      paidAt: DateTime.tryParse('${j['paid_at'] ?? ''}')?.toLocal(),
      status: '${j['status'] ?? ''}',
      refunded: (j['refunded_amount'] as num?)?.toDouble() ?? 0,
      reference: '${j['reference'] ?? ''}',
      nif: nif,
      payerName: '${j['payer_name'] ?? ''}',
      partnerName: '${j['partner_name'] ?? ''}',
      partnerLogo: (j['partner_logo'] as String?)?.trim().isEmpty == true ? null : j['partner_logo'] as String?,
      partnerAddress: '${j['partner_address'] ?? ''}',
      eventDate: DateTime.tryParse('${j['event_date'] ?? ''}'),
      people: (j['people'] as num?)?.toInt(),
      feeInvoiceStatus: inv?['status'] as String?,
      feeInvoiceNumber: inv?['number'] as String?,
      feeInvoiceUrl: inv?['url'] as String?,
    );
  }
}

final paymentReceiptProvider = FutureProvider.autoDispose.family<PaymentReceipt?, String>((ref, id) async {
  final r = await supabase.rpc('my_payment_receipt', params: {'p_payment_id': id});
  if (r is! Map) return null;
  return PaymentReceipt.fromJson(Map<String, dynamic>.from(r));
});

/// NIF com espaços: 245 123 456.
String nifLabel(String n) => n.length == 9 ? '${n.substring(0, 3)} ${n.substring(3, 6)} ${n.substring(6)}' : n;

/// Quem pagou na app (migração 271), para o restaurante passar a fatura:
/// o nome, quanto (sem a taxa de serviço) e o NIF.
class BookingPayer {
  final String paymentId;
  final String name;
  final String type;
  final double amount;
  final DateTime? paidAt;
  final String? nif;
  const BookingPayer({required this.paymentId, required this.name, required this.type, required this.amount, this.paidAt, this.nif});
}

final partnerBookingPayersProvider = FutureProvider.autoDispose.family<List<BookingPayer>, String>((ref, bookingId) async {
  try {
    final rows = await supabase.rpc('partner_booking_payers', params: {'p_booking_id': bookingId});
    return [
      for (final r in (rows as List).cast<Map>())
        BookingPayer(
          paymentId: '${r['payment_id']}',
          name: '${r['payer_name'] ?? 'Cliente'}',
          type: '${r['type'] ?? ''}',
          amount: (r['amount'] as num?)?.toDouble() ?? 0,
          paidAt: DateTime.tryParse('${r['paid_at'] ?? ''}')?.toLocal(),
          nif: r['invoice_nif'] as String?,
        ),
    ];
  } catch (_) {
    // Sem a migração 271 ainda: a secção não aparece.
    return const [];
  }
});

/// Os meus pagamentos feitos numa reserva (para «Ver comprovativo»).
final myBookingPaymentsProvider = FutureProvider.autoDispose.family<List<({String id, String type, double amount, DateTime? paidAt})>, String>((ref, bookingId) async {
  final me = supabase.auth.currentUser?.id;
  if (me == null) return const [];
  try {
    final rows = await supabase
        .from('payments')
        .select('id, type, amount, paid_at')
        .eq('booking_id', bookingId)
        .eq('payer_id', me)
        .inFilter('status', ['paid', 'refunded'])
        .order('paid_at');
    return [
      for (final r in (rows as List).cast<Map>())
        (
          id: '${r['id']}',
          type: '${r['type']}',
          amount: (r['amount'] as num?)?.toDouble() ?? 0,
          paidAt: DateTime.tryParse('${r['paid_at'] ?? ''}')?.toLocal(),
        ),
    ];
  } catch (_) {
    return const [];
  }
});

String paymentKindLabel(String type) => switch (type) {
      'deposit' => 'Sinal',
      'final_payment' => 'O resto',
      'guest_share' => 'A tua parte',
      _ => 'Pagamento',
    };
