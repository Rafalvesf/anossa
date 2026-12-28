import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/exports/export_files.dart' deferred as xfiles;
import '../../../core/payments/payment_receipt.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/hero_icons.dart';
import '../../../shared/money.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/premium_kit.dart' show PillButton, StickyActionBar;
import '../../../shared/widgets/snappy_tap.dart';

const _wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const _mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];
String _hm(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
String receiptDay(DateTime d, {bool year = false}) => '${_wd[d.weekday - 1]} ${d.day} ${_mo[d.month - 1]}${year ? ' ${d.year}' : ''}';

/// Comprovativo (mockup 41h): o que pagaste, o total com a taxa, o
/// pagamento, as duas faturas e «Descarregar PDF». Não é uma fatura.
class ReceiptScreen extends ConsumerWidget {
  final String paymentId;
  const ReceiptScreen({super.key, required this.paymentId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(paymentReceiptProvider(paymentId));
    final r = async.value;
    return GradientScaffold(
      background: AppBackground.feed,
      body: Stack(children: [
        KitPage(
          pinnedBack: true,
          bottom: 120,
          children: [
            const KitHeader(),
            if (r != null) _RestaurantLine(r),
            KitTitle('Comprovativo', subtitle: 'O que pagaste na À Nossa!.'),
            if (async.isLoading && r == null)
              const Padding(padding: EdgeInsets.only(top: 40), child: Center(child: CircularProgressIndicator()))
            else if (r == null)
              const Padding(
                padding: EdgeInsets.only(top: 24),
                child: Text('Não deu para abrir este comprovativo. Tenta outra vez.', style: _meta),
              )
            else
              ..._body(context, r),
          ],
        ),
        if (r != null)
          StickyActionBar(button: PillButton('Descarregar PDF', onPressed: () => _download(context, r))),
      ]),
    );
  }

  List<Widget> _body(BuildContext context, PaymentReceipt r) {
    final paid = r.paidAt;
    return [
      const KitCaps('O que pagaste'),
      _kv(r.kindLabel, euros(r.amount, cents: true)),
      Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(children: [
          const Text('Total da refeição', style: _meta),
          const Spacer(),
          Text(euros(r.amount, cents: true), style: _strong16),
        ]),
      ),
      Container(
        margin: const EdgeInsets.only(top: 16),
        padding: const EdgeInsets.only(top: 12),
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppTheme.sectionLine, width: 2))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
          const Text('PAGASTE', style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
          const Spacer(),
          Text(euros(r.total, cents: true), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.ink)),
        ]),
      ),
      if ((r.serviceFee ?? 0) > 0)
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text('Inclui ${euros(r.serviceFee!, cents: true)} de taxa de serviço', style: _meta),
          ),
        ),
      if (r.refunded > 0)
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Align(alignment: Alignment.centerRight, child: Text('Devolvido: ${euros(r.refunded, cents: true)}', style: _meta)),
        ),
      const KitCaps('Pagamento'),
      if (paid != null) _kv('Quando', '${receiptDay(paid, year: true)}, ${_hm(paid)}'),
      _kv('Referência', r.reference),
      _kv('NIF na fatura', r.nif == null ? 'Sem NIF' : nifLabel(r.nif!), last: true),
      const KitCaps('Faturas'),
      _InvoiceRow(
        title: 'Fatura da refeição',
        sub: '${r.partnerName.isEmpty ? 'O restaurante' : r.partnerName} passa-a${r.nif == null ? '' : ' com o teu NIF'}.',
        value: euros(r.amount, cents: true),
      ),
      if ((r.serviceFee ?? 0) > 0)
        _InvoiceRow(
          title: 'Fatura da taxa de serviço',
          sub: r.feeInvoiceStatus == 'issued'
              ? 'Da À Nossa!${r.feeInvoiceNumber == null ? '' : ', ${r.feeInvoiceNumber}'}'
              : 'Da À Nossa!, chega por email quando sair.',
          value: euros(r.serviceFee!, cents: true),
          onDownload: r.feeInvoiceStatus == 'issued' && r.feeInvoiceUrl != null
              ? () => launchUrl(Uri.parse(r.feeInvoiceUrl!), mode: LaunchMode.externalApplication)
              : null,
        ),
      Container(
        margin: const EdgeInsets.only(top: 16),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: const Color(0xFFE4EAF1), borderRadius: BorderRadius.circular(6)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Não é uma fatura', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF2C4258))),
          SizedBox(height: 2),
          Text('Serve para saberes o que pagaste. As faturas estão aqui em cima.',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF2C4258))),
        ]),
      ),
    ];
  }

  Widget _kv(String k, String v, {bool last = false}) => Container(
        constraints: const BoxConstraints(minHeight: 44),
        decoration: BoxDecoration(border: last ? null : const Border(bottom: BorderSide(color: AppTheme.line))),
        child: Row(children: [
          Text(k, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.inkMuted)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(v,
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink, fontFeatures: [FontFeature.tabularFigures()])),
          ),
        ]),
      );

  Future<void> _download(BuildContext context, PaymentReceipt r) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await xfiles.loadLibrary();
      final bytes = await xfiles.paymentProofPdf(r);
      await xfiles.deliverFile(bytes, 'comprovativo-${r.reference}.pdf', xfiles.pdfMime);
    } catch (_) {
      messenger.showSnackBar(const SnackBar(content: Text('Não foi possível criar o PDF. Tenta outra vez.')));
    }
  }
}

const _meta = TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted);
const _strong16 = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink);

class _RestaurantLine extends StatelessWidget {
  final PaymentReceipt r;
  const _RestaurantLine(this.r);
  @override
  Widget build(BuildContext context) {
    final paid = r.paidAt;
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Container(
            width: 52,
            height: 52,
            color: AppTheme.inset,
            child: r.partnerLogo == null ? null : Image.network(r.partnerLogo!, fit: BoxFit.cover, errorBuilder: (_, _, _) => const SizedBox()),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(r.partnerName, maxLines: 1, overflow: TextOverflow.ellipsis, style: _strong16),
            if (paid != null) Text('${receiptDay(paid)} ${_hm(paid)}', style: _meta),
          ]),
        ),
      ]),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  final String title;
  final String sub;
  final String value;
  final VoidCallback? onDownload;
  const _InvoiceRow({required this.title, required this.sub, required this.value, this.onDownload});

  @override
  Widget build(BuildContext context) {
    final row = Container(
      constraints: const BoxConstraints(minHeight: 60),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: _strong16),
            const SizedBox(height: 2),
            Text(sub, style: _meta),
          ]),
        ),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink)),
        if (onDownload != null) ...[const SizedBox(width: 10), const Icon(Hi.arrowDownTray, size: 22, color: AppTheme.ink)],
      ]),
    );
    return onDownload == null ? row : SnappyTap(onTap: onDownload!, semanticLabel: 'Descarregar $title', child: row);
  }
}
