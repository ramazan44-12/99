import 'package:flutter/material.dart';
import 'package:yeil_balant/models/announcement.dart';
import 'package:yeil_balant/services/local_storage_service.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  bool isLoading = true;
  List<AnnouncementItem> items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await LocalStorageService.getAnnouncements();
    if (!mounted) return;
    setState(() {
      items = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Duyurular ve Eğitimler')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final a = items[i];
                  final color = a.kategori == 'Eğitim'
                      ? Theme.of(context).colorScheme.tertiary
                      : a.kategori == 'Uyarı'
                          ? Colors.red
                          : Theme.of(context).colorScheme.primary;
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: color.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              a.kategori == 'Eğitim'
                                  ? Icons.school
                                  : a.kategori == 'Uyarı'
                                      ? Icons.warning_amber
                                      : Icons.campaign,
                              color: color,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                a.baslik,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: color,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(a.icerik, style: Theme.of(context).textTheme.bodyMedium),
                        const SizedBox(height: 6),
                        Text('${a.tarih} • ${a.kategori}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}
