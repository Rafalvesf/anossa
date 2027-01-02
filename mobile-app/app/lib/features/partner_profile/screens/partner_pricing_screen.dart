import 'package:copo_dagua_app/shared/hero_icons.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../shared/widgets/sized_network_image.dart';
import '../../../shared/widgets/page_kit.dart';
import '../../../shared/widgets/vat_confirm.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/premium_kit.dart' show PillButton, StickyActionBar;

import '../../../core/models/models.dart';
import '../../../core/partner_app/partner_app_providers.dart';
import '../../../core/partner_profile/partner_completion.dart';
import '../../../core/partner_profile/partner_profile_controller.dart';
import '../../../core/supabase/supabase_config.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/gradient_scaffold.dart';
import '../../../shared/widgets/line_tabs.dart' show BigTitle;
import '../../../shared/widgets/snappy_tap.dart';
import '../../../shared/widgets/feedback.dart';
import 'package:copo_dagua_app/shared/widgets/press_scale.dart';
import '../menus/extra_editor.dart';
import '../menus/includes_sheet.dart' show ItemThumb, includesSummary;
import '../menus/menu_editor.dart';
import '../menus/menu_kit.dart';
import '../menus/section_sheets.dart';

/// Menus vivos que um restaurante pode ter (o 269 conta só os não apagados).
const _maxPackages = 10;

/// Menus e preços (mockup 08): «COMO COBRAS», os MENUS e os EXTRAS por
/// secção (as fixas e as criadas, com as partes como subtítulos), cada
/// linha a deslizar para o lápis e o caixote, e «+ Nova secção».
class PartnerPricingScreen extends ConsumerStatefulWidget {
  const PartnerPricingScreen({super.key});

  @override
  ConsumerState<PartnerPricingScreen> createState() => _PartnerPricingScreenState();
}

class _PartnerPricingScreenState extends ConsumerState<PartnerPricingScreen> {
  bool _busy = false;
  final Set<String> _closed = {}; // listas reduzidas: 'menus' e as secções

  Future<void> _withBusy(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
      ref.invalidate(partnerPricingProvider);
      await ref.read(partnerProfileControllerProvider.notifier).refreshReviewStatus();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não foi possível guardar. Tenta novamente.')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setMode(String mode) => _withBusy(() => setPartnerPricingMode(mode));

  Future<void> _saveAveragePrice(double? price, String note) => _withBusy(() => setAverageQuotePrice(price, note: note));

  Future<void> _editMenu(ServicePackage? pkg, int count) async {
    if (await openMenuEditor(context, package: pkg, position: count) && mounted) {
      ref.invalidate(partnerPricingProvider);
    }
  }

  Future<void> _deleteMenu(ServicePackage pkg) async {
    final ok = await confirmDelete(
      context,
      title: 'Apagar o ${pkg.name}?',
      body: 'Deixa de aparecer na tua página e às mesas. Não dá para voltar atrás.',
      rows: const [('Reservas com este menu', 'Ficam como estão'), ('Extras que inclui', 'Ficam nos teus extras')],
    );
    if (ok) await _withBusy(() => removeServicePackage(pkg.id));
  }

  Future<void> _editExtra({ServiceExtra? extra, String? section}) async {
    await openExtraEditor(context, ref, extra: extra, section: section);
  }

  Future<void> _deleteExtra(ServiceExtra e) async {
    final ok = await confirmDelete(
      context,
      title: 'Apagar ${e.name}?',
      body: 'Deixa de aparecer na tua página e às mesas. Não dá para voltar atrás.',
      rows: const [('Reservas com este extra', 'Ficam como estão'), ('Menus que o incluem', 'Deixam de o ter')],
    );
    if (!ok) return;
    await _withBusy(() => removeServiceExtra(e.id));
    ref.invalidate(partnerOwnExtrasProvider);
  }

  Future<void> _deleteSection(ExtraSectionView s) async {
    // Com extras, o popup da secção pergunta para onde passam.
    if (s.all.isNotEmpty) {
      await showEditSectionSheet(context, groupId: s.group!.id);
      return;
    }
    final ok = await confirmDelete(context, title: 'Apagar ${s.label}?', body: 'Deixa de aparecer aos clientes. Não dá para voltar atrás.');
    if (!ok) return;
    await _withBusy(() async {
      for (final (p, _) in s.parts) {
        await removeExtraGroup(p.id);
      }
      await removeExtraGroup(s.group!.id);
    });
    ref.invalidate(partnerExtraGroupsProvider);
  }

  Widget _caret(String key, int count) =>
      count > 1 ? CollapseCaret(open: !_closed.contains(key), onTap: () => setState(() => _closed.contains(key) ? _closed.remove(key) : _closed.add(key))) : const SizedBox.shrink();

  Widget _extraRow(ServiceExtra e) => SwipeRow(
        onEdit: () => _editExtra(extra: e),
        onDelete: () => _deleteExtra(e),
        child: _ItemRow(
          photo: e.imageUrl,
          size: 40,
          title: e.name,
          price: '${priceLabel(e.price)}${e.priceUnit == 'person' ? ' p/ pessoa' : ''}',
          last: false,
          // Bebida sem tipo (mockup 08): a margem precisa do IVA certo.
          warn: e.drinkKind == null && (ref.read(partnerExtraLayoutProvider).value?.inDrinks(ref.read(partnerExtraLayoutProvider).value!.placementsOf(e.id)) ?? false)
              ? 'Escolher o tipo de bebida'
              : null,
          onTap: _busy ? null : () => _editExtra(extra: e),
        ),
      );

  List<Widget> _sectionBlock(ExtraSectionView s) {
    final key = s.base != null ? 'b:${s.base}' : 'g:${s.group!.id}';
    final all = s.all;
    final open = !_closed.contains(key);
    return [
      const SizedBox(height: 18),
      SwipeRow(
        onEdit: () => showEditSectionSheet(context, base: s.base, groupId: s.group?.id),
        onDelete: s.fixed ? null : () => _deleteSection(s),
        child: Container(
          color: Colors.white,
          child: Row(children: [
            Expanded(child: MenuCaps('${s.label} (${all.length})', bottom: 0)),
            LineButton('+ Juntar', height: 32, expand: false, onPressed: _busy ? null : () => _editExtra(section: key)),
            _caret(key, all.length),
          ]),
        ),
      ),
      if (all.isEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: Text('Ainda sem ${s.label.toLowerCase()}.', style: _meta)),
      if (open) ...[
        for (final e in s.loose) _extraRow(e),
        for (final (part, list) in s.parts)
          if (list.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(top: 14, bottom: 2),
              child: Text(part.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
            ),
            for (final e in list) _extraRow(e),
          ],
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final pricingAsync = ref.watch(partnerPricingProvider);
    final me = supabase.auth.currentUser?.id;

    final List<Widget> content = pricingAsync.when(
      loading: () => const [Padding(padding: EdgeInsets.only(top: 40), child: Center(child: CircularProgressIndicator(strokeWidth: 2)))],
      error: (err, st) => [AsyncErrorView(onRetry: () => ref.invalidate(partnerPricingProvider))],
      data: (pricing) {
        final packages = pricing.packages;
        final isPackages = pricing.pricingMode == 'packages';
        final layout = ref.watch(partnerExtraLayoutProvider).value;
        final completion = ref.watch(partnerCompletionProvider).value;
        final menusOpen = !_closed.contains('menus');
        return [
          // Mockup «08d» (2026-12-20): depois do primeiro menu, enquanto o
          // perfil não estiver completo.
          if (isPackages && packages.isNotEmpty && completion != null && !completion.complete) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.green50,
                border: Border.all(color: AppTheme.green100),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(color: AppTheme.action, shape: BoxShape.circle),
                  child: const Icon(Hi.check, size: 18, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Primeiro menu guardado', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                    SizedBox(height: 2),
                    Text('Falta pouco para apareceres aos clientes.', style: _meta),
                  ]),
                ),
                const SizedBox(width: 8),
                SolidButton('Ver o que falta', height: 32, expand: false, onPressed: () => context.go('/partner-home')),
              ]),
            ),
            const SizedBox(height: 20),
          ],
          const MenuCaps('Como cobras'),
          Row(children: [
            Expanded(child: _ModePill('Menus e produtos', on: isPackages, onTap: _busy ? null : () => _setMode('packages'))),
            const SizedBox(width: 8),
            Expanded(child: _ModePill('Por orçamento', on: !isPackages, onTap: _busy ? null : () => _setMode('quote_only'))),
          ]),
          if (!isPackages) ...[
            const _BigCaps('Quanto pode custar'),
            const Text('Os clientes pedem-te um orçamento à medida, sem menus com preço.', style: _meta),
            const SizedBox(height: 16),
            _AverageQuoteField(
              initialValue: pricing.averageQuotePrice,
              initialNote: pricing.referenceNote,
              busy: _busy,
              onSave: _saveAveragePrice,
            ),
          ] else ...[
            const SizedBox(height: 24),
            Row(children: [const Expanded(child: BigTitle('Menus')), _caret('menus', packages.length)]),
            const SizedBox(height: 4),
            if (menusOpen)
              for (var i = 0; i < packages.length; i++)
                SwipeRow(
                  onEdit: () => _editMenu(packages[i], packages.length),
                  onDelete: () => _deleteMenu(packages[i]),
                  child: _ItemRow(
                    photo: packages[i].imageUrl,
                    size: 52,
                    title: packages[i].name,
                    sub: includesSummary(
                      layout,
                      packages[i].includes,
                      [for (final l in ref.watch(partnerPackageLinksProvider).value ?? const <PackageLink>[]) if (l.packageId == packages[i].id && l.relation == 'includes') l],
                      empty: packages[i].description,
                    ),
                    price: '${packages[i].isStartingPrice ? 'Desde ' : ''}${priceLabel(packages[i].price)}',
                    unit: switch (packages[i].priceUnit) { 'person' => 'por pessoa', 'unit' => 'por peça', _ => null },
                    last: i == packages.length - 1,
                    onTap: _busy ? null : () => _editMenu(packages[i], packages.length),
                  ),
                ),
            if (packages.length < _maxPackages) ...[
              const SizedBox(height: 14),
              LineButton('+ Adicionar menu', height: 44, onPressed: _busy ? null : () => _editMenu(null, packages.length)),
            ],
            const SizedBox(height: 8),
            const Text('Cada pessoa escolhe um menu depois de reservar. Toca num menu para mudar o preço, a foto ou o que inclui.', style: _meta),
            if (packages.isNotEmpty) ...[
              const SizedBox(height: 28),
              const BigTitle('Extras'),
              const Padding(padding: EdgeInsets.only(top: 6), child: Text('Aparecem depois dos menus, para a mesa ou para cada um.', style: _meta)),
              if (layout != null)
                for (final s in layout.sections()) ..._sectionBlock(s),
              const SizedBox(height: 18),
              LineButton('+ Nova secção', height: 44, onPressed: _busy ? null : () => showNewSectionSheet(context)),
              const SizedBox(height: 8),
              const Text('Para o que não é entrada, bebida nem sobremesa, com o nome que quiseres (p.ex. Petiscos para partilhar).', style: _meta),
            ],
          ],
          const SizedBox(height: 24),
          const _FinalPaymentDaysCard(),
        ];
      },
    );

    return GradientScaffold(
      background: AppBackground.feed,
      body: Stack(children: [
        KitPage(
          pinnedBack: true,
          bottom: 160,
          children: [
            const KitHeader(),
            const KitTitle('Menus e preços', subtitle: 'O que os clientes veem e escolhem depois de reservar'),
            const SizedBox(height: 20),
            ...content,
          ],
        ),
        if (me != null)
          StickyActionBar(
            button: PillButton('Ver como os clientes', outlined: true, onPressed: () => context.push('/parceiro/$me')),
            note: 'As mudanças aparecem logo na tua página',
          ),
      ]),
    );
  }
}

const _meta = TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.inkMuted, height: 1.35);

/// Título 16 negrito em maiúsculas (28 acima).
class _BigCaps extends StatelessWidget {
  final String text;
  const _BigCaps(this.text);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 28),
        child: Text(text.toUpperCase(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
      );
}

class _ModePill extends StatelessWidget {
  final String label;
  final bool on;
  final VoidCallback? onTap;
  const _ModePill(this.label, {required this.on, required this.onTap});
  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap ?? () {},
        child: Container(
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: on ? AppTheme.action : AppTheme.inset, borderRadius: BorderRadius.circular(6)),
          child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: on ? Colors.white : AppTheme.ink)),
        ),
      );
}

/// Linha de um menu (foto 52) ou extra (foto 40): foto quadrada com cantos
/// 6 e a sombra, nome 16, o que inclui 13, o preço à direita e a seta.
class _ItemRow extends StatelessWidget {
  final String? photo;
  final double size;
  final String title;
  final String? sub;
  final String price;
  final String? unit;
  final bool last;
  final VoidCallback? onTap;

  /// Pílula suave amarela por baixo do nome (p.ex. «Escolher o tipo de bebida»).
  final String? warn;
  const _ItemRow({required this.photo, required this.size, required this.title, this.sub, required this.price, this.unit, required this.last, required this.onTap, this.warn});

  @override
  Widget build(BuildContext context) => SnappyTap(
        onTap: onTap ?? () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: Colors.white, border: last ? null : const Border(bottom: BorderSide(color: AppTheme.line))),
          child: Row(children: [
            Expanded(
              // A foto ao topo da primeira linha (regra 2027-01-02).
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: 2), child: ItemThumb(url: photo, size: size)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
                if (sub != null && sub!.trim().isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(sub!, maxLines: 2, overflow: TextOverflow.ellipsis, style: _meta),
                ],
                if (warn != null) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFFDF1DC), borderRadius: BorderRadius.circular(4)),
                    child: Text(warn!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF8A5A00))),
                  ),
                ],
              ]),
            ),
              ]),
            ),
            const SizedBox(width: 8),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(price, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
              if (unit != null) Text(unit!, style: _meta),
            ]),
            const SizedBox(width: 4),
            const Icon(Hi.chevronRight, size: 18, color: AppTheme.inkMuted),
          ]),
        ),
      );
}

/// Valor médio dos orçamentos que o parceiro costuma fazer — pedido
/// explícito do utilizador (2026-09-04): "os parceiros quando colocam a
/// opção orçamento devem colocar um valor médio... para o casal ter uma
/// ideia de quanto lhes pode ficar este parceiro". Mostrado ao casal em
/// `partner_detail_screen.dart` quando não há pacotes fixos. Guarda em
/// `partner_profiles.average_quote_price`
/// (`database/migrations/049_partner_average_quote_price.sql`).
class _AverageQuoteField extends StatefulWidget {
  final double? initialValue;
  final String? initialNote;
  final bool busy;
  final void Function(double? price, String note) onSave;

  const _AverageQuoteField({
    required this.initialValue,
    this.initialNote,
    required this.busy,
    required this.onSave,
  });

  @override
  State<_AverageQuoteField> createState() => _AverageQuoteFieldState();
}

class _AverageQuoteFieldState extends State<_AverageQuoteField> {
  late final _price = TextEditingController(
    text: widget.initialValue == null ? '' : widget.initialValue!.toStringAsFixed(0),
  );
  late final _note = TextEditingController(text: widget.initialNote ?? '');

  @override
  void dispose() {
    _price.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Valor de referência (pedido do Rafael, 2026-11-20): aparece aos
    // clientes em «Quanto pode custar», na barra de baixo e no popup
    // «Pedir orçamento», com a nota a dizer para que é.
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        controller: _note,
        maxLength: 80,
        decoration: const InputDecoration(
          labelText: 'Para quê',
          hintText: 'Ex.: bolo de 3 andares para 100 pessoas',
        ),
      ),
      const SizedBox(height: 8),
      Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            controller: _price,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Valor de referência (€)'),
          ),
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: PressScale(child: FilledButton(
            onPressed: widget.busy
                ? null
                : () async {
                    final v = double.tryParse(_price.text.trim().replaceAll(',', '.'));
                    if (v != null && v > 0 && !await confirmVatIncluded(context, v)) return;
                    if (!mounted) return;
                    widget.onSave(v, _note.text);
                  },
            child: const Text('Guardar'),
          )),
        ),
      ],
      ),
    ]);
  }
}

/// Linha vaga (2026-11-15: «pede ao parceiro para ser específico»): sem
/// um número nem uma unidade (horas, pessoas, unidades…).
bool isVagueLine(String line) {
  final t = line.trim().toLowerCase();
  if (t.isEmpty) return false;
  if (RegExp(r'\d').hasMatch(t)) return false;
  const units = ['hora', 'pessoa', 'unidade', 'minuto', 'dia', 'noite', 'página', 'foto', 'garrafa', 'prato', 'convidado'];
  final hasNumberWord = RegExp(r'\b(um|uma|dois|duas|três|quatro|cinco|seis|sete|oito|nove|dez|meio|meia)\b').hasMatch(t);
  return !(hasNumberWord && units.any(t.contains));
}

/// Prazo do resto (migrações 204/205): até quantos dias antes do evento o
/// cliente tem de pagar o resto — 14 por defeito, pode baixar até 1. O
/// pagamento abre 6 dias antes desse prazo. Pedido do Rafael, 2026-11-20.
final _finalPaymentDaysProvider = FutureProvider.autoDispose<int?>((ref) async {
  final id = supabase.auth.currentUser?.id;
  if (id == null) return null;
  try {
    final row = await supabase.from('partner_profiles').select('final_payment_days').eq('id', id).maybeSingle();
    return (row?['final_payment_days'] as num?)?.toInt() ?? 14;
  } catch (_) {
    return null; // migração 205 por correr
  }
});

class _FinalPaymentDaysCard extends ConsumerStatefulWidget {
  const _FinalPaymentDaysCard();

  @override
  ConsumerState<_FinalPaymentDaysCard> createState() => _FinalPaymentDaysCardState();
}

class _FinalPaymentDaysCardState extends ConsumerState<_FinalPaymentDaysCard> {
  int? _days;

  Future<void> _set(int days) async {
    final id = supabase.auth.currentUser?.id;
    if (id == null) return;
    setState(() => _days = days);
    try {
      await supabase.from('partner_profiles').update({'final_payment_days': days}).eq('id', id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível guardar. Tenta novamente.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loaded = ref.watch(_finalPaymentDaysProvider).value;
    if (loaded == null && _days == null) return const SizedBox.shrink();
    final days = _days ?? loaded!;
    Widget step(IconData icon, String label, int? to) => Semantics(
          button: true,
          label: label,
          child: SnappyTap(
            onTap: to == null ? null : () => _set(to),
            child: Container(
              width: 36,
              height: 36,
              // Botão redondo preto, ícone branco (DESIGN.md §2); sem ação fica esbatido.
              decoration: BoxDecoration(
                  color: to == null ? AppTheme.ink.withValues(alpha: 0.25) : AppTheme.ink, shape: BoxShape.circle),
              child: Icon(icon, size: 16, color: Colors.white),
            ),
          ),
        );
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppTheme.line)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          const Expanded(
            child: Text('Prazo para pagar o resto',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          ),
          step(Hi.minus, 'Menos um dia', days > 1 ? days - 1 : null),
          SizedBox(
            width: 72,
            child: Text('$days ${days == 1 ? 'dia' : 'dias'}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          ),
          step(Hi.plus, 'Mais um dia', days < 14 ? days + 1 : null),
        ]),
        const SizedBox(height: 6),
        Text(
          'O cliente paga o resto (ou o valor todo, se não houver sinal) até $days ${days == 1 ? 'dia (24 h)' : 'dias'} antes do evento — 14 por defeito. '
          'O pagamento abre 6 dias antes desse prazo e, sem pagamento, a reserva é cancelada. '
          'O sinal paga-se até 30 dias antes e não se ajusta.',
          style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted, height: 1.4),
        ),
      ]),
    );
  }
}

/// Foto de um menu, pacote ou extra (259): quadrado reto 88 com a foto ou
/// «Juntar foto»; tocar escolhe da galeria (sem reduzir: a versão leve faz-se
/// ao subir) e sobe logo. «Tirar» limpa.
class ItemPhotoPicker extends StatefulWidget {
  final String? url;
  final ValueChanged<String?> onChanged;
  final double size;
  final String? label;
  final String? sub;
  const ItemPhotoPicker({super.key, required this.url, required this.onChanged, this.size = 88, this.label, this.sub});

  @override
  State<ItemPhotoPicker> createState() => _ItemPhotoPickerState();
}

class _ItemPhotoPickerState extends State<ItemPhotoPicker> {
  bool _busy = false;

  Future<void> _pick() async {
    if (_busy) return;
    final f = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (f == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final url = await uploadMenuImage(f);
      if (mounted) widget.onChanged(url);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não deu para subir a foto. Tenta outra vez.')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final url = widget.url;
    return Row(children: [
      SnappyTap(
        onTap: _pick,
        child: Container(
          width: widget.size,
          height: widget.size,
          color: AppTheme.inset,
          child: _busy
              ? const Center(child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2)))
              : url == null
                  ? const Icon(Hi.photo, size: 26, color: AppTheme.inkMuted)
                  : SizedNetworkImage(url, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.label ?? (url == null ? 'Juntar foto' : 'Foto'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.ink)),
          const SizedBox(height: 2),
          Text(widget.sub ?? 'Opcional. Aparece ao lado do nome na tua página.',
              style: const TextStyle(fontSize: 13, color: AppTheme.inkMuted)),
          if (url != null) ...[
            const SizedBox(height: 6),
            SnappyTap(
              onTap: () => widget.onChanged(null),
              child: const Text('Tirar', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.ink)),
            ),
          ],
        ]),
      ),
    ]);
  }
}

// ------------------------------------------------- o primeiro menu e extras

/// «O teu primeiro menu» (mockup «08b»): a mesma página do menu, sem os
/// grupos nem o custo; «Guardar menu e avançar» abre «Queres juntar extras?».
class PartnerFirstMenuScreen extends StatelessWidget {
  const PartnerFirstMenuScreen({super.key});
  @override
  Widget build(BuildContext context) => const MenuEditorScreen(first: true);
}

/// «Queres juntar extras?» (mockup «08c»): o menu acabado de guardar e as
/// secções Entradas, Bebidas, Sobremesas (e as criadas) com «+ Juntar», e
/// «+ Nova secção». «Continuar» e «Saltar, junto depois» levam a «Menus e preços».
class PartnerFirstExtrasScreen extends ConsumerWidget {
  const PartnerFirstExtrasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void done() => context.pushReplacement('/partner-pricing');
    final packages = ref.watch(partnerPricingProvider).value?.packages ?? const <ServicePackage>[];
    final layout = ref.watch(partnerExtraLayoutProvider).value;
    final first = packages.isEmpty ? null : packages.first;
    return GradientScaffold(
      background: AppBackground.feed,
      body: Stack(children: [
        KitPage(
          pinnedBack: true,
          bottom: 190,
          children: [
            const KitHeader(),
            const KitTitle('Queres juntar extras?',
                subtitle: 'Aparecem aos clientes depois de escolherem os menus. Podes saltar e juntar depois.'),
            if (first != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(border: Border.all(color: AppTheme.line), borderRadius: BorderRadius.circular(6)),
                child: _ItemRow(
                  photo: first.imageUrl,
                  size: 52,
                  title: first.name,
                  sub: first.includes.join(', '),
                  price: priceLabel(first.price),
                  unit: switch (first.priceUnit) { 'person' => 'por pessoa', 'unit' => 'por peça', _ => null },
                  last: true,
                  onTap: null,
                ),
              ),
              const SizedBox(height: 6),
              const Text('O teu primeiro menu, já guardado.', style: _meta),
            ],
            if (layout != null)
              for (final s in layout.sections())
                Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  const SizedBox(height: 22),
                  Row(children: [
                    Expanded(child: MenuCaps('${s.label} (${s.all.length})', bottom: 0)),
                    LineButton('+ Juntar', height: 32, expand: false,
                        onPressed: () => openExtraEditor(context, ref, section: s.base != null ? 'b:${s.base}' : 'g:${s.group!.id}')),
                  ]),
                  if (s.all.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.line))),
                      child: Text('Ainda sem ${s.label.toLowerCase()}', style: _meta),
                    ),
                  for (final e in s.all)
                    _ItemRow(
                      photo: e.imageUrl,
                      size: 40,
                      title: e.name,
                      price: priceLabel(e.price),
                      last: false,
                      onTap: () => openExtraEditor(context, ref, extra: e),
                    ),
                ]),
            const SizedBox(height: 18),
            LineButton('+ Nova secção', height: 44, onPressed: () => showNewSectionSheet(context)),
            const SizedBox(height: 8),
            const Text('Para o que não é entrada, bebida nem sobremesa, com o nome que quiseres (p.ex. Petiscos para partilhar).', style: _meta),
          ],
        ),
        StickyActionBar(
          button: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            PillButton('Continuar', onPressed: done),
            const SizedBox(height: 10),
            SnappyTap(
              onTap: done,
              semanticLabel: 'Saltar, junto depois',
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text('Saltar, junto depois',
                    textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.inkMuted)),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
