import 'package:flutter/material.dart';
import 'package:yeil_balant/models/livestock_animal.dart';
import 'package:yeil_balant/services/local_storage_service.dart';

class LivestockScreen extends StatefulWidget {
  const LivestockScreen({super.key});

  @override
  State<LivestockScreen> createState() => _LivestockScreenState();
}

class _LivestockScreenState extends State<LivestockScreen> {
  bool isLoading = true;
  List<LivestockAnimal> animals = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await LocalStorageService.getLivestock();
    if (!mounted) return;
    setState(() {
      animals = data;
      isLoading = false;
    });
  }

  Color _statusColor(LivestockAnimal a) {
    final today = DateTime.now();
    final next = DateTime.tryParse(a.sonrakiAsiTarihi) ?? today;
    if (next.isBefore(today.subtract(const Duration(days: 1)))) return Colors.red;
    if (next.difference(today).inDays <= 7) return Colors.orange;
    return Colors.green;
  }

  Future<void> _addAnimalDialog() async {
    final formKey = GlobalKey<FormState>();
    String ad = '';
    String kulak = '';
    String tur = 'Sığır';
    String sonAsi = _today();
    String sonrakiAsi = _plusDays(30);
    String notlar = '';

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Yeni Hayvan'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Ad'),
                  onSaved: (v) => ad = v?.trim() ?? '',
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Zorunlu' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Kulak No'),
                  onSaved: (v) => kulak = v?.trim() ?? '',
                ),
                DropdownButtonFormField<String>(
                  value: tur,
                  items: const [
                    DropdownMenuItem(value: 'Sığır', child: Text('Sığır')),
                    DropdownMenuItem(value: 'Koyun', child: Text('Koyun')),
                    DropdownMenuItem(value: 'Keçi', child: Text('Keçi')),
                    DropdownMenuItem(value: 'Kanatlı', child: Text('Kanatlı')),
                  ],
                  onChanged: (v) => tur = v ?? 'Sığır',
                  decoration: const InputDecoration(labelText: 'Tür'),
                ),
                TextFormField(
                  initialValue: sonAsi,
                  decoration: const InputDecoration(labelText: 'Son Aşı (YYYY-MM-DD)'),
                  onSaved: (v) => sonAsi = v?.trim() ?? _today(),
                ),
                TextFormField(
                  initialValue: sonrakiAsi,
                  decoration: const InputDecoration(labelText: 'Sonraki Aşı (YYYY-MM-DD)'),
                  onSaved: (v) => sonrakiAsi = v?.trim() ?? _plusDays(30),
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Notlar'),
                  onSaved: (v) => notlar = v?.trim() ?? '',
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
              final item = LivestockAnimal(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                ad: ad,
                kulakNo: kulak,
                tur: tur,
                sonAsiTarihi: sonAsi,
                sonrakiAsiTarihi: sonrakiAsi,
                notlar: notlar,
              );
              final list = [...animals, item];
              await LocalStorageService.saveLivestock(list);
              if (!mounted) return;
              setState(() => animals = list);
              Navigator.pop(context);
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  Future<void> _markVaccinated(LivestockAnimal a) async {
    final today = _today();
    final next = _plusDays(90);
    final updated = animals.map((e) {
      if (e.id == a.id) {
        return LivestockAnimal(
          id: e.id,
          ad: e.ad,
          kulakNo: e.kulakNo,
          tur: e.tur,
          sonAsiTarihi: today,
          sonrakiAsiTarihi: next,
          notlar: e.notlar,
        );
      }
      return e;
    }).toList();
    await LocalStorageService.saveLivestock(updated);
    if (!mounted) return;
    setState(() => animals = updated);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Aşı bilgisi güncellendi')));
  }

  String _today() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  String _plusDays(int days) {
    final d = DateTime.now().add(Duration(days: days));
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sürü ve Aşı Takvimi'),
        actions: [
          IconButton(onPressed: _addAnimalDialog, icon: const Icon(Icons.add)),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: animals.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.pets_outlined, size: 80, color: Theme.of(context).colorScheme.outline),
                            const SizedBox(height: 12),
                            const Text('Kayıtlı hayvan yok'),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      itemCount: animals.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 4),
                      itemBuilder: (context, i) {
                        final a = animals[i];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _statusColor(a).withValues(alpha: 0.15),
                            child: Icon(Icons.vaccines, color: _statusColor(a)),
                          ),
                          title: Text('${a.ad} • ${a.tur}'),
                          subtitle: Text('Son aşı: ${a.sonAsiTarihi} • Sonraki: ${a.sonrakiAsiTarihi}\nKulak No: ${a.kulakNo}${a.notlar.isNotEmpty ? '\nNot: ${a.notlar}' : ''}'),
                          isThreeLine: true,
                          trailing: OutlinedButton.icon(
                            onPressed: () => _markVaccinated(a),
                            icon: const Icon(Icons.check, size: 18),
                            label: const Text('Aşı Yapıldı'),
                          ),
                        );
                      },
                    ),
            ),
    );
  }
}
