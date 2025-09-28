import 'package:flutter/material.dart';
import 'package:yeil_balant/widgets/custom_widgets.dart';
import 'package:yeil_balant/screens/profile_screen.dart';
import 'package:yeil_balant/screens/weather_screen.dart';
import 'package:yeil_balant/screens/crop_planning_screen.dart';
import 'package:yeil_balant/screens/forest_management_screen.dart';
import 'package:yeil_balant/screens/services_screen.dart';
import 'package:yeil_balant/services/local_storage_service.dart';
import 'package:yeil_balant/models/farmer_profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FarmerProfile? farmerProfile;
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeContent(),
    const WeatherScreen(),
    const CropPlanningScreen(),
    const ForestManagementScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await LocalStorageService.initializeDefaultData();
    final profile = await LocalStorageService.getFarmerProfile();
    if (mounted) {
      setState(() {
        farmerProfile = profile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Theme.of(context).colorScheme.surface,
          selectedItemColor: Theme.of(context).colorScheme.primary,
          unselectedItemColor: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
          elevation: 0,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Ana Sayfa',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.wb_sunny_outlined),
              activeIcon: Icon(Icons.wb_sunny),
              label: 'Hava Durumu',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.agriculture_outlined),
              activeIcon: Icon(Icons.agriculture),
              label: 'Mahsul',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.park_outlined),
              activeIcon: Icon(Icons.park),
              label: 'Orman',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  FarmerProfile? farmerProfile;
  
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await LocalStorageService.getFarmerProfile();
    if (mounted) {
      setState(() {
        farmerProfile = profile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Ministry logo on the left
                        SizedBox(
                          width: 48,
                          height: 48,
                          child: Image.asset(
                            'assets/tarim_orman_logo.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stack) => Icon(
                              Icons.account_balance,
                              size: 28,
                              color: Colors.red,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Title text on the right
                        Expanded(
                          child: Text(
                            'Arguvan Kaymakamlığı İlçe Tarım ve Orman Müdürlüğü',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.onSurface,
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    if (farmerProfile != null)
                      Text(
                        'Hoş geldiniz, ${farmerProfile!.ad} ${farmerProfile!.soyad}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                  ],
                ),
              ),

              // Quick Stats
              if (farmerProfile != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Toplam Arazi',
                          value: '${farmerProfile!.toplamArazi} da',
                          icon: Icons.landscape,
                          color: Theme.of(context).colorScheme.tertiary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          title: 'Aktif Mahsul',
                          value: '2',
                          icon: Icons.eco,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 32),

              // Feature Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Özellikler',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    FeatureCard(
                      title: 'Hava Durumu',
                      subtitle: 'Güncel hava koşulları ve tahminler',
                      icon: Icons.wb_sunny,
                      imageUrl: 'https://pixabay.com/get/g330dc35e050f9167d152533019816d0cd6f0367b049d4c0ea8bec76fe0cfe404be5b50f6a058226b3343e6fe5011ef4df64f6fdf1cf68527c5a61ae0f4727e59_1280.jpg',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WeatherScreen()),
                      ),
                    ),

                    FeatureCard(
                      title: 'Mahsul Planlama',
                      subtitle: 'Ekim ve hasat takvimi yönetimi',
                      icon: Icons.agriculture,
                      imageUrl: 'https://pixabay.com/get/g9ade30fa77193420cb220a10b0100f50b245b0d2d74221113dde3aabcae2be64df71117b0e75ad5986c6f5ce83a7779f395435121dac5acb13013015cb537dd6_1280.jpg',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CropPlanningScreen()),
                      ),
                    ),

                    FeatureCard(
                      title: 'Orman Yönetimi',
                      subtitle: 'Orman alanları izleme ve bakım',
                      icon: Icons.park,
                      imageUrl: 'https://pixabay.com/get/g6255f4898ff8589171032072e0c9e14fea16709f3bb7550588caab910a9df10f77dd76c9002fe6b2d5c70581d5721d6bdf64620d2989244364bad68f6fb443e8_1280.jpg',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ForestManagementScreen()),
                      ),
                    ),

                    FeatureCard(
                      title: 'Profil Yönetimi',
                      subtitle: 'Kişisel bilgiler ve arazi detayları',
                      icon: Icons.person,
                      imageUrl: 'https://pixabay.com/get/g1b220571498f75db38b5131ae62ded578a766a1143cf7ddc00300c7d1b7d5b058d72533baf4d9a432ee4095e4788be7ee511b1257c0c2c8f8d7b008b98afa7b7_1280.jpg',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProfileScreen()),
                      ),
                    ),

                    FeatureCard(
                      title: 'Tüm Hizmetler',
                      subtitle: 'Tarım Cebimde başlıkları + ek modüller',
                      icon: Icons.apps,
                      imageUrl: 'https://pixabay.com/get/g1eea9a54aff4dcac23fc3fe6ebfba4969143bbe8970fdc07ba5f2525d5fba6e2d3f053d2d3dce0f2bd72362625431f74877affca00aabc33fc67db1e9831599f_1280.jpg',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ServicesScreen()),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}