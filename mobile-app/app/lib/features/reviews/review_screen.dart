import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show PostgrestException;

import '../../core/media/image_upload.dart';
import '../../core/models/models.dart';
import '../../core/partners/partner_providers.dart';
import '../../core/reviews/review_providers.dart';
import '../../core/supabase/supabase_config.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/hero_icons.dart';
import '../../shared/text_case.dart';
import '../../shared/widgets/island_sheet.dart';
import '../../shared/widgets/press_scale.dart';
import '../../shared/widgets/snappy_tap.dart';
import '../partners/widgets/partner_cards.dart' show PartnerPhoto;

const _red = Color(0xFF9A3B27);
const _wd = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const _mo = ['jan', 'fev', 'mar', 'abr', 'mai', 'jun', 'jul', 'ago', 'set', 'out', 'nov', 'dez'];

/// Avaliar (mockup 50 «Como correu?») e editar (50b «A tua avaliação»): a
/// linha do restaurante em cima, o título 28, A TUA NOTA com os 4 critérios
/// (5 estrelas verdes cada), a nota geral numa caixa `#F2F2F2`, o
/// comentário (até 1000) e até 6 fotos, 3 por linha a toda a largura. Na
/// barra fixa: «Publicar avaliação» ou, a editar, «Apagar» + «Guardar».
class ReviewScreen extends ConsumerStatefulWidget {
  final String bookingId;
  final String partnerId;
  final String? eventName;
  final DateTime? date;
  const ReviewScreen({super.key, required this.bookingId, required this.partnerId, this.eventName, this.date});

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  final _comment = TextEditingController();
  final _scores = <int>[0, 0, 0, 0];
  final _photos = <String>[];
  bool _loaded = false;
  bool _busy = false;
  Review? _existing;

  static const _criteria = ['Comida', 'Atendimento', 'Ambiente', 'Qualidade e preço'];

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _load(Review? r) {
    if (_loaded) return;
    _loaded = true;
    _existing = r;
    if (r == null) return;
    _scores
      ..[0] = r.food ?? r.rating
      ..[1] = r.service ?? r.rating
      ..[2] = r.ambience ?? r.rating
      ..[3] = r.value ?? r.rating;
    _comment.text = r.comment ?? '';
    _photos.addAll(r.photos);
  }

  double get _avg => _scores.every((s) => s > 0) ? _scores.reduce((a, b) => a + b) / 4 : 0;

  Future<void> _addPhotos() async {
    final me = supabase.auth.currentUser?.id;
    if (me == null) return;
    // Os seletores não reduzem: o original chega inteiro (regra das imagens).
    final files = await ImagePicker().pickMultiImage(limit: 6 - _photos.length);
    for (final f in files.take(6 - _photos.length)) {
      final bytes = await f.readAsBytes();
      final path = '$me/${DateTime.now().microsecondsSinceEpoch}.${f.name.split('.').last.toLowerCase()}';
      try {
        await uploadImageBinary('review-photos', path, bytes);
        if (mounted) setState(() => _photos.add(path));
      } catch (_) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não deu para juntar a foto.')));
      }
    }
  }

  Future<void> _save() async {
    if (_busy || _scores.any((s) => s == 0)) return;
    setState(() => _busy = true);
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await saveReviewV2(
        ref,
        bookingId: widget.bookingId,
        partnerId: widget.partnerId,
        reviewId: _existing?.id,
        food: _scores[0],
        service: _scores[1],
        ambience: _scores[2],
        value: _scores[3],
        comment: _comment.text.trim().isEmpty ? null : _comment.text.trim(),
        photos: _photos,
      );
      messenger.showSnackBar(SnackBar(content: Text(_existing == null ? 'Avaliação publicada.' : 'Avaliação guardada.')));
      router.pop();
    } on PostgrestException catch (e) {
      messenger.showSnackBar(SnackBar(
        content: Text(e.code == 'P0008'
            ? 'Só é possível avaliar depois do dia da reserva.'
            : e.code == '42883'
                ? 'A avaliação nova ainda não está disponível. Tenta mais tarde.'
                : 'Não foi possível guardar. Tenta outra vez.'),
      ));
    } catch (_) {
      messenger.showSnackBar(const SnackBar(content: Text('Não foi possível guardar. Tenta outra vez.')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete(String partnerName) async {
    final r = _existing;
    if (r == null) return;
    final ok = await showIslandSheet<bool>(context: context, builder: (_) => _DeleteSheet(partnerName: partnerName));
    if (ok != true || !mounted) return;
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await deleteMyReview(ref, reviewId: r.id, bookingId: widget.bookingId, partnerId: widget.partnerId);
      messenger.showSnackBar(const SnackBar(content: Text('Avaliação apagada.')));
      router.pop();
    } catch (_) {
      messenger.showSnackBar(const SnackBar(content: Text('Não foi possível apagar. Tenta outra vez.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final reviewAsync = ref.watch(reviewForBookingProvider(widget.bookingId));
    if (reviewAsync.isLoading && !_loaded) {
      return const Scaffold(backgroundColor: Colors.white, body: Center(child: CircularProgressIndicator()));
    }
    _load(reviewAsync.value);
    final partner = ref.watch(partnerByIdProvider(widget.partnerId)).value;
    final name = capFirst(partner?.name ?? '');
    final editing = _existing != null;
    final d = widget.date?.toLocal();
    final meta = [if (widget.eventName != null) widget.eventName!, if (d != null) '${_wd[d.weekday - 1]} ${d.day} ${_mo[d.month - 1]}'].join(', ');
    final pub = _existing?.createdAt.toLocal();
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(children: [
        ListView(
          padding: EdgeInsets.fromLTRB(0, top, 0, 160 + bottom),
          children: [
            // A linha do restaurante em cima (presa ao topo das páginas da reserva).
            Container(
              padding: const EdgeInsets.fromLTRB(10, 8, AppTheme.screenMargin, 12),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
              child: Row(children: [
                SnappyTap(
                  onTap: () => context.pop(),
                  semanticLabel: 'Voltar',
                  child: const SizedBox(width: 44, height: 44, child: Icon(Hi.chevronLeft, size: 24, color: AppTheme.ink)),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
                  child: ClipRRect(borderRadius: BorderRadius.circular(6), child: partner == null ? const ColoredBox(color: AppTheme.inset) : PartnerPhoto(partner, iconSize: 16)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                    if (meta.isNotEmpty) Text(meta, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                  ]),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.screenMargin),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const SizedBox(height: 8),
                Text(editing ? 'A tua avaliação' : 'Como correu?', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                const SizedBox(height: 2),
                Text(
                  editing && pub != null
                      ? 'Publicada a ${pub.day} ${_mo[pub.month - 1]}. Toca nas estrelas ou no texto para mudar.'
                      : 'A tua avaliação aparece no perfil da $name com o teu nome.',
                  style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted),
                ),
                _caps('A tua nota'),
                for (final (i, c) in _criteria.indexed)
                  Container(
                    constraints: const BoxConstraints(minHeight: 52),
                    decoration: BoxDecoration(border: i == 3 ? null : const Border(bottom: BorderSide(color: AppTheme.line))),
                    child: Row(children: [
                      Expanded(child: Text(c, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink))),
                      for (var s = 1; s <= 5; s++)
                        Semantics(
                          button: true,
                          label: '$c, $s de 5',
                          child: GestureDetector(
                            onTap: () => setState(() => _scores[i] = s),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Icon(Hi.star, size: 26, color: s <= _scores[i] ? AppTheme.action : const Color(0xFFE0E0E0)),
                            ),
                          ),
                        ),
                    ]),
                  ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
                  child: Row(children: [
                    const Expanded(child: Text('Nota geral', style: TextStyle(fontSize: 13, color: AppTheme.inkMuted))),
                    const Icon(Hi.star, size: 20, color: AppTheme.action),
                    const SizedBox(width: 4),
                    Text(_avg == 0 ? '—' : _avg.toStringAsFixed(1).replaceAll('.', ','),
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                  ]),
                ),
                _caps('O que queres dizer (opcional)'),
                TextField(
                  controller: _comment,
                  maxLength: 1000,
                  minLines: 3,
                  maxLines: 6,
                  style: const TextStyle(fontSize: 15),
                  decoration: const InputDecoration(counterText: '', hintText: 'O que gostaste, o que podia ser melhor…'),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 24, bottom: 12),
                  child: Row(children: [
                    Expanded(child: Text('FOTOS (OPCIONAL)', style: _capsStyle)),
                    Text('${_photos.length} de 6', style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
                  ]),
                ),
                // Até 6, 3 por linha a toda a largura (50b).
                GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (final p in _photos)
                      Stack(fit: StackFit.expand, children: [
                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), boxShadow: AppTheme.photoShadow),
                          child: ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.network(reviewPhotoUrl(p), fit: BoxFit.cover)),
                        ),
                        Positioned(
                          right: 4,
                          top: 4,
                          child: SnappyTap(
                            onTap: () => setState(() => _photos.remove(p)),
                            semanticLabel: 'Tirar a foto',
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                              child: const Icon(Hi.xMark, size: 14, color: AppTheme.ink),
                            ),
                          ),
                        ),
                      ]),
                    if (_photos.length < 6)
                      SnappyTap(
                        onTap: _addPhotos,
                        child: Container(
                          decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
                          child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(Hi.camera, size: 22, color: AppTheme.ink),
                            SizedBox(height: 4),
                            Text('Juntar', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                          ]),
                        ),
                      ),
                  ],
                ),
              ]),
            ),
          ],
        ),
        // Barra fixa de baixo (cantos 35, interior 12).
        Positioned(
          left: AppTheme.screenMargin,
          right: AppTheme.screenMargin,
          bottom: 20 + bottom,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(35), boxShadow: AppTheme.navBarShadow),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                if (editing) ...[
                  Expanded(
                    child: PressScale(
                      child: OutlinedButton(
                        onPressed: _busy ? null : () => _delete(name),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                          foregroundColor: _red,
                          side: const BorderSide(color: _red, width: 1.5),
                          shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(23))),
                        ),
                        child: const Text('Apagar'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: PressScale(
                    child: FilledButton(
                      onPressed: _busy || _scores.any((s) => s == 0) ? null : _save,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        shape: const RoundedSuperellipseBorder(borderRadius: BorderRadius.all(Radius.circular(23))),
                      ),
                      child: Text(editing ? 'Guardar' : 'Publicar avaliação'),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 6),
              Text(editing ? 'As mudanças aparecem logo no perfil.' : 'Podes mudar ou apagar depois.',
                  style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
            ]),
          ),
        ),
      ]),
    );
  }
}

const _capsStyle = TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700, color: AppTheme.inkMuted);
Widget _caps(String t) => Padding(padding: const EdgeInsets.only(top: 24, bottom: 4), child: Text(t.toUpperCase(), style: _capsStyle));

/// 50c «Apagar a tua avaliação?»: o que acontece numa caixa `#F2F2F2` e
/// «Manter» + «Apagar» vermelho escuro.
class _DeleteSheet extends StatelessWidget {
  final String partnerName;
  const _DeleteSheet({required this.partnerName});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(AppTheme.screenMargin, 16, AppTheme.screenMargin, 20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Apagar a tua avaliação?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          const SizedBox(height: 2),
          Text('Deixa de aparecer no perfil da $partnerName. Não dá para voltar atrás.', style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(color: AppTheme.inset, borderRadius: BorderRadius.circular(6)),
            child: Column(children: [
              _line('A nota da $partnerName', 'Deixa de contar', border: true),
              _line('As tuas fotos', 'Saem também'),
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
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), backgroundColor: _red),
                  child: const Text('Apagar'),
                ),
              ),
            ),
          ]),
        ]),
      );

  Widget _line(String a, String b, {bool border = false}) => Container(
        constraints: const BoxConstraints(minHeight: 44),
        decoration: BoxDecoration(border: border ? const Border(bottom: BorderSide(color: Color(0xFFD9D9D9))) : null),
        child: Row(children: [
          Expanded(child: Text(a, style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted))),
          Text(b, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink)),
        ]),
      );
}
