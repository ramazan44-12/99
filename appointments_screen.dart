import 'package:flutter/material.dart';
import 'package:yeil_balant/models/appointment.dart';
import 'package:yeil_balant/services/local_storage_service.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  bool isLoading = true;
  List<AppointmentRecord> items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await LocalStorageService.getAppointments();
    if (!mounted) return;
    setState(() {
      items = data;
      isLoading = false;
    });
  }

  Future<void> _addDialog() async {
    final formKey = GlobalKey<FormState>();
    String baslik = '';
    String tarih = _today();
    String saat = '10:00';
    String konum = 'Arguvan';
    String notlar = '';
    String durum = 'Beklemede';

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Randevu Oluştur'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Başlık'),
                  onSaved: (v) => baslik = v?.trim() ?? '',
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Zorunlu' : null,
                ),
                TextFormField(
                  initialValue: tarih,
                  decoration: const InputDecoration(labelText: 'Tarih (YYYY-MM-DD)'),
                  onSaved: (v) => tarih = v?.trim() ?? _today(),
                ),
                TextFormField(
                  initialValue: saat,
                  decoration: const InputDecoration(labelText: 'Saat (HH:mm)'),
                  onSaved: (v) => saat = v?.trim() ?? '10:00',
                ),
                TextFormField(
                  initialValue: konum,
                  decoration: const InputDecoration(labelText: 'Konum'),
                  onSaved: (v) => konum = v?.trim() ?? 'Arguvan',
                ),
                DropdownButtonFormField<String>(
                  value: durum,
                  items: const [
                    DropdownMenuItem(value: 'Beklemede', child: Text('Beklemede')),
                    DropdownMenuItem(value: 'Onaylandı', child: Text('Onaylandı')),
                    DropdownMenuItem(value: 'Tamamlandı', child: Text('Tamamlandı')),
                  ],
                  onChanged: (v) => durum = v ?? 'Beklemede',
                  decoration: const InputDecoration(labelText: 'Durum'),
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
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Vazgeç')),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              formKey.currentState!.save();
              final item = AppointmentRecord(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                baslik: baslik,
                tarih: tarih,
                saat: saat,
                konum: konum,
                durum: durum,
                notlar: notlar,
              );
              final list = [...items, item];
              await LocalStorageService.saveAppointments(list);
              if (!mounted) return;
              setState(() => items = list);
              Navigator.pop(context);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String s) {
    switch (s.toLowerCase()) {
      case 'onaylandı':
        return Colors.green;
      case 'tamamlandı':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Randevularım'),
        actions: [
          IconButton(onPressed: _addDialog, icon: const Icon(Icons.add)),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: items.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.event_outlined, size: 80, color: Theme.of(context).colorScheme.outline),
                            const SizedBox(height: 12),
                            const Text('Henüz randevu yok'),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: items.length,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      itemBuilder: (context, i) {
                        final a = items[i];
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _statusColor(a.durum).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(a.durum, style: TextStyle(color: _statusColor(a.durum), fontWeight: FontWeight.w600)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(a.baslik, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                                    Text('${a.tarih} • ${a.saat} • ${a.konum}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
                                    if (a.notlar.isNotEmpty)
                                      Text(a.notlar, style: Theme.of(context).textTheme.bodySmall),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
    );
  }

  String _today() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }
}
