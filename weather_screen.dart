import 'package:flutter/material.dart';
import 'package:yeil_balant/widgets/custom_widgets.dart';
import 'package:yeil_balant/services/local_storage_service.dart';
import 'package:yeil_balant/services/weather_service.dart';
import 'package:yeil_balant/models/weather_data.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  List<WeatherData> weatherData = [];
  bool isLoading = true;
  final _service = MgmWeatherService();

  @override
  void initState() {
    super.initState();
    _loadWeatherData();
  }

  Future<void> _loadWeatherData() async {
    setState(() => isLoading = true);

    // Try MGM first
    final mgm = await _service.fetchProvinceForecast(province: 'Malatya');

    if (mgm.isNotEmpty) {
      await LocalStorageService.saveWeatherData(mgm);
      if (!mounted) return;
      setState(() {
        weatherData = mgm;
        isLoading = false;
      });
      return;
    }

    // Fallback to cached local data if MGM unavailable
    final cached = await LocalStorageService.getWeatherData();
    if (!mounted) return;
    setState(() {
      weatherData = cached;
      isLoading = false;
    });

    if (cached.isEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('MGM servisinden veri alınamadı ve önbellekte kayıt bulunamadı.')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('MGM servisinden veri alınamadı, önbellekteki veriler gösteriliyor.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hava Durumu'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshWeatherData,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Current Weather Section
                    if (weatherData.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Theme.of(context).colorScheme.primary,
                                Theme.of(context).colorScheme.primary.withValues(alpha: 0.8),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Bugün',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
                                        ),
                                      ),
                                      Text(
                                        weatherData.first.durum,
                                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                          color: Theme.of(context).colorScheme.onPrimary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        '${weatherData.first.sicaklik}°',
                                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                          color: Theme.of(context).colorScheme.onPrimary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.water_drop,
                                            size: 16,
                                            color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '%${weatherData.first.nem}',
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  _buildWeatherDetail(
                                    Icons.air,
                                    'Rüzgar',
                                    '${weatherData.first.ruzgarHizi} km/h',
                                    context,
                                  ),
                                  _buildWeatherDetail(
                                    Icons.water_drop_outlined,
                                    'Yağış',
                                    weatherData.first.yagisOlasiligi,
                                    context,
                                  ),
                                  _buildWeatherDetail(
                                    Icons.visibility,
                                    'Görüş',
                                    'İyi',
                                    context,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Weather Forecast List
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        'Hava Durumu Tahminleri',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    ...weatherData.map((weather) => WeatherCard(
                          date: weather.tarih,
                          temperature: weather.sicaklik,
                          condition: weather.durum,
                          advice: weather.tavsiye,
                          humidity: weather.nem,
                        )),

                    // Agricultural Tips
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.tertiaryContainer,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.agriculture,
                                  color: Theme.of(context).colorScheme.tertiary,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Tarım Tavsiyeleri',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).colorScheme.onTertiaryContainer,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '• Kış aylarında toprak işleme için uygun hava koşullarını bekleyin\n'
                              '• Donlu havalarda bitkileri koruma önlemleri alın\n'
                              '• Yağışlı dönemlerde tarla trafiğini minimize edin\n'
                              '• Hava sıcaklığı 5°C altında ilaçlama yapmayın',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onTertiaryContainer,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildWeatherDetail(IconData icon, String label, String value, BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.8),
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Future<void> _refreshWeatherData() async {
    setState(() {
      isLoading = true;
    });

    final mgm = await _service.fetchProvinceForecast(province: 'Malatya');

    if (mgm.isNotEmpty) {
      await LocalStorageService.saveWeatherData(mgm);
      if (!mounted) return;
      setState(() {
        weatherData = mgm;
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('MGM verileri güncellendi.')),
      );
      return;
    }

    // Keep previous data if MGM failed
    final cached = await LocalStorageService.getWeatherData();
    if (!mounted) return;
    setState(() {
      weatherData = cached;
      isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('MGM erişimi başarısız. Mevcut veriler gösteriliyor.')),
    );
  }
}
