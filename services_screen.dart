import 'package:flutter/material.dart';
import 'package:yeil_balant/screens/weather_screen.dart';
import 'package:yeil_balant/screens/crop_planning_screen.dart';
import 'package:yeil_balant/screens/forest_management_screen.dart';
import 'package:yeil_balant/screens/pest_disease_screen.dart';
import 'package:yeil_balant/screens/fertilization_irrigation_screen.dart';
import 'package:yeil_balant/screens/livestock_screen.dart';
import 'package:yeil_balant/screens/appointments_screen.dart';
import 'package:yeil_balant/screens/market_prices_screen.dart';
import 'package:yeil_balant/screens/announcements_screen.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final ScrollController _controller = ScrollController();

  Future<void> _refresh() async {
    // Gelecekte ağ üzerinden veriler yenilenebilir
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hizmetler'),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            controller: _controller,
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              _sectionHeader(context, 'Bitkisel Üretim'),
              _serviceTile(
                context,
                title: 'Hava Durumu ve Uyarılar',
                icon: Icons.wb_sunny_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WeatherScreen()),
                ),
              ),
              _serviceTile(
                context,
                title: 'Mahsul Planlama (Ekim/Hasat)',
                icon: Icons.agriculture_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CropPlanningScreen()),
                ),
              ),
              _serviceTile(
                context,
                title: 'Gübreleme ve Sulama Rehberi',
                icon: Icons.water_drop_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FertilizationIrrigationScreen()),
                ),
              ),
              _serviceTile(
                context,
                title: 'Zararlı/Hastalık Takibi',
                icon: Icons.bug_report_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PestDiseaseScreen()),
                ),
              ),

              _sectionHeader(context, 'Hayvansal Üretim'),
              _serviceTile(
                context,
                title: 'Sürü ve Aşı Takvimi',
                icon: Icons.pets_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LivestockScreen()),
                ),
              ),
              _serviceTile(
                context,
                title: 'Küpe ve Kayıt İşlemleri',
                icon: Icons.badge_outlined,
                onTap: () => _comingSoon(context),
              ),

              _sectionHeader(context, 'Orman ve Doğa'),
              _serviceTile(
                context,
                title: 'Orman Yönetimi',
                icon: Icons.park_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ForestManagementScreen()),
                ),
              ),

              _sectionHeader(context, 'Başvurular ve Destekler'),
              _serviceTile(
                context,
                title: 'Destek Başvuruları (ÇKS, IPARD, vb.)',
                icon: Icons.assignment_outlined,
                onTap: () => _comingSoon(context),
              ),
              _serviceTile(
                context,
                title: 'Randevu Oluştur',
                icon: Icons.event_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
                ),
              ),

              _sectionHeader(context, 'Pazar ve Bilgilendirme'),
              _serviceTile(
                context,
                title: 'Ürün Fiyatları ve Pazar',
                icon: Icons.trending_up_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MarketPricesScreen()),
                ),
              ),
              _serviceTile(
                context,
                title: 'Duyurular ve Eğitimler',
                icon: Icons.campaign_outlined,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AnnouncementsScreen()),
                ),
              ),

              _sectionHeader(context, 'Belgelerim'),
              _serviceTile(
                context,
                title: 'Belgelerim (PDF/Resim)',
                icon: Icons.folder_open_outlined,
                onTap: () => _comingSoon(context),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
      ),
    );
  }

  Widget _serviceTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      tileColor: Theme.of(context).colorScheme.surface,
    );
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Yakında eklenecek'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
