import 'package:flutter/material.dart';
import 'package:yeil_balant/models/pest_record.dart';
import 'package:yeil_balant/services/local_storage_service.dart';

class PestDiseaseScreen extends StatefulWidget {
  const PestDiseaseScreen({super.key});

  @override
  State<PestDiseaseScreen> createState() => _PestDiseaseScreenState();
}

class _PestDiseaseScreenState extends State<PestDiseaseScreen> {
  bool isLoading = true;
  List<PestRecord> records = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await LocalStorageService.getPestRecords();
    if (!mounted) return;
    setState(() {
      records = data;
      isLoading = false;
    });
  }

  Future<void> _addRecordDialog() async {
    final formKey = GlobalKey<FormState>();
    String mahsul = '';
    String baslik = '';
    String tur = 'Zararlı';
    String tarih = _today();
    String siddet = 'Orta';
    String notlar = '';

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Yeni Kayıt'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Mahsul'),
                    onSaved: (v) => mahsul = v?.trim() ?? '',
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Zorunlu' : null,
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Başlık'),
                    onSaved: (v) => baslik = v?.trim() ?? '',
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Zorunlu' : null,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: tur,
                    items: const [
                      DropdownMenuItem(value: 'Zararlı', child: Text('Zararlı')),
                      DropdownMenuItem(value: 'Hastalık', child: Text('Hastalık')),
                    ],
                    onChanged: (v) => tur = v ?? 'Zararlı',
                    decoration: const InputDecoration(labelText: 'Tür'),
                  ),
                  TextFormField(
                    initialValue: tarih,
                    decoration: const InputDecoration(labelText: 'Tarih (YYYY-MM-DD)'),
                    onSaved: (v) => tarih = v?.trim() ?? _today(),
                  ),
                  DropdownButtonFormField<String>(
                    value: siddet,
                    items: const [
                      DropdownMenuItem(value: 'Düşük', child: Text('Düşük')),
                      DropdownMenuItem(value: 'Orta', child: Text('Orta')),
                      DropdownMenuItem(value: 'Yüksek', child: Text('Yüksek')),
                    ],
                    onChanged: (v) => siddet = v ?? 'Orta',
                    decoration: const InputDecoration(labelText: 'Şiddet'),
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Notlar'),
                    onSaved: (v) => notlar = v?.trim() ?? '',
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                formKey.currentState!.save();
                final newItem = PestRecord(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  mahsul: mahsul,
                  baslik: baslik,
                  tur: tur,
                  tarih: tarih,
                  siddet: siddet,
                  notlar: notlar,
                );
                final list = [...records, newItem];
                await LocalStorageService.savePestRecords(list);
                if (!mounted) return;
                setState(() => records = list);
                Navigator.pop(context);
              },
              child: const Text('Kaydet'),
            ),
          ],
        );
      },
    );
  }

  String _today() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  Color _severityColor(String s) {
    switch (s.toLowerCase()) {
      case 'düşük':
        return Colors.green;
      case 'orta':
        return Colors.orange;
      case 'yüksek':
        return Colors.red;
      default:
        return Theme.of(context).colorScheme.outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zararlı / Hastalık Takibi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addRecordDialog,
            tooltip: 'Yeni Kayıt',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: records.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bug_report_outlined, size: 80, color: Theme.of(context).colorScheme.outline),
                            const SizedBox(height: 12),
                            Text('Kayıt bulunamadı', style: Theme.of(context).textTheme.titleMedium),
                            Text('Yeni bir gözlem eklemek için + simgesine dokunun',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      itemCount: records.length,
                      itemBuilder: (context, i) {
                        final r = records[i];
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2)),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.primaryContainer,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      r.tur == 'Zararlı' ? Icons.bug_report : Icons.sick,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(r.baslik,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(fontWeight: FontWeight.bold)),
                                        Text('${r.mahsul} • ${r.tarih}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: _severityColor(r.siddet).withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(r.siddet,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(color: _severityColor(r.siddet), fontWeight: FontWeight.w600)),
                                  ),
                                ],
                              ),
                              if (r.notlar.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Text(r.notlar, style: Theme.of(context).textTheme.bodyMedium),
                              ]
                            ],
                          ),
                        );
                      },
                    ),
            ),
    );
  }
}
