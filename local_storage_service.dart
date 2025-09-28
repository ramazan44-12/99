import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yeil_balant/models/farmer_profile.dart';
import 'package:yeil_balant/models/crop_data.dart';
import 'package:yeil_balant/models/weather_data.dart';
import 'package:yeil_balant/models/pest_record.dart';
import 'package:yeil_balant/models/livestock_animal.dart';
import 'package:yeil_balant/models/appointment.dart';
import 'package:yeil_balant/models/announcement.dart';
import 'package:yeil_balant/models/market_price.dart';

class LocalStorageService {
  static const String _farmerProfileKey = 'farmer_profile';
  static const String _cropDataKey = 'crop_data';
  static const String _forestAreasKey = 'forest_areas';
  static const String _weatherDataKey = 'weather_data';
  static const String _pestRecordsKey = 'pest_records';
  static const String _livestockKey = 'livestock_data';
  static const String _appointmentsKey = 'appointments_data';
  static const String _announcementsKey = 'announcements_data';
  static const String _marketPricesKey = 'market_prices_data';

  // Çiftçi Profili İşlemleri
  static Future<void> saveFarmerProfile(FarmerProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_farmerProfileKey, jsonEncode(profile.toJson()));
  }

  static Future<FarmerProfile?> getFarmerProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final profileJson = prefs.getString(_farmerProfileKey);
    if (profileJson != null) {
      return FarmerProfile.fromJson(jsonDecode(profileJson));
    }
    return null;
  }

  // Mahsul Verileri İşlemleri
  static Future<void> saveCropData(List<CropData> crops) async {
    final prefs = await SharedPreferences.getInstance();
    final cropsJson = crops.map((crop) => crop.toJson()).toList();
    await prefs.setString(_cropDataKey, jsonEncode(cropsJson));
  }

  static Future<List<CropData>> getCropData() async {
    final prefs = await SharedPreferences.getInstance();
    final cropsJson = prefs.getString(_cropDataKey);
    if (cropsJson != null) {
      final cropsList = jsonDecode(cropsJson) as List;
      return cropsList.map((crop) => CropData.fromJson(crop)).toList();
    }
    return [];
  }

  // Orman Alanları İşlemleri
  static Future<void> saveForestAreas(List<ForestArea> areas) async {
    final prefs = await SharedPreferences.getInstance();
    final areasJson = areas.map((area) => area.toJson()).toList();
    await prefs.setString(_forestAreasKey, jsonEncode(areasJson));
  }

  static Future<List<ForestArea>> getForestAreas() async {
    final prefs = await SharedPreferences.getInstance();
    final areasJson = prefs.getString(_forestAreasKey);
    if (areasJson != null) {
      final areasList = jsonDecode(areasJson) as List;
      return areasList.map((area) => ForestArea.fromJson(area)).toList();
    }
    return [];
  }

  // Hava Durumu Verileri
  static Future<void> saveWeatherData(List<WeatherData> weatherList) async {
    final prefs = await SharedPreferences.getInstance();
    final weatherJson = weatherList.map((weather) => weather.toJson()).toList();
    await prefs.setString(_weatherDataKey, jsonEncode(weatherJson));
  }

  static Future<List<WeatherData>> getWeatherData() async {
    final prefs = await SharedPreferences.getInstance();
    final weatherJson = prefs.getString(_weatherDataKey);
    if (weatherJson != null) {
      final weatherList = jsonDecode(weatherJson) as List;
      return weatherList.map((weather) => WeatherData.fromJson(weather)).toList();
    }
    return [];
  }

  // Zararlı / Hastalık Kayıtları
  static Future<void> savePestRecords(List<PestRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    final list = records.map((e) => e.toJson()).toList();
    await prefs.setString(_pestRecordsKey, jsonEncode(list));
  }

  static Future<List<PestRecord>> getPestRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_pestRecordsKey);
    if (data != null) {
      final list = jsonDecode(data) as List;
      return list.map((e) => PestRecord.fromJson(e)).toList();
    }
    return [];
  }

  // Hayvancılık (Sürü ve Aşı Takvimi)
  static Future<void> saveLivestock(List<LivestockAnimal> animals) async {
    final prefs = await SharedPreferences.getInstance();
    final list = animals.map((e) => e.toJson()).toList();
    await prefs.setString(_livestockKey, jsonEncode(list));
  }

  static Future<List<LivestockAnimal>> getLivestock() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_livestockKey);
    if (data != null) {
      final list = jsonDecode(data) as List;
      return list.map((e) => LivestockAnimal.fromJson(e)).toList();
    }
    return [];
  }

  // Randevular
  static Future<void> saveAppointments(List<AppointmentRecord> items) async {
    final prefs = await SharedPreferences.getInstance();
    final list = items.map((e) => e.toJson()).toList();
    await prefs.setString(_appointmentsKey, jsonEncode(list));
  }

  static Future<List<AppointmentRecord>> getAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_appointmentsKey);
    if (data != null) {
      final list = jsonDecode(data) as List;
      return list.map((e) => AppointmentRecord.fromJson(e)).toList();
    }
    return [];
  }

  // Duyurular
  static Future<void> saveAnnouncements(List<AnnouncementItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final list = items.map((e) => e.toJson()).toList();
    await prefs.setString(_announcementsKey, jsonEncode(list));
  }

  static Future<List<AnnouncementItem>> getAnnouncements() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_announcementsKey);
    if (data != null) {
      final list = jsonDecode(data) as List;
      return list.map((e) => AnnouncementItem.fromJson(e)).toList();
    }
    return [];
  }

  // Pazar Fiyatları
  static Future<void> saveMarketPrices(List<MarketPriceItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final list = items.map((e) => e.toJson()).toList();
    await prefs.setString(_marketPricesKey, jsonEncode(list));
  }

  static Future<List<MarketPriceItem>> getMarketPrices() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_marketPricesKey);
    if (data != null) {
      final list = jsonDecode(data) as List;
      return list.map((e) => MarketPriceItem.fromJson(e)).toList();
    }
    return [];
  }

  // Varsayılan verileri yükle
  static Future<void> initializeDefaultData() async {
    final profile = await getFarmerProfile();
    if (profile == null) {
      await saveFarmerProfile(FarmerProfile(
        id: '1',
        ad: 'Mehmet',
        soyad: 'Yılmaz',
        telefon: '0542 123 45 67',
        adres: 'Arguvan Merkez, Malatya',
        toplamArazi: 15.5,
        mahsulTuru: 'Buğday, Mısır',
        kayitTarihi: '2024-01-15',
      ));
    }

    final crops = await getCropData();
    if (crops.isEmpty) {
      await saveCropData([
        CropData(
          id: '1',
          mahsulAdi: 'Buğday',
          ekimTarihi: '2024-10-15',
          hasatTarihi: '2025-07-20',
          araziBuyuklugu: 8.0,
          durum: 'Ekildi',
          notlar: 'Kışlık buğday ekimi tamamlandı',
          beklenenVerim: 400,
        ),
        CropData(
          id: '2',
          mahsulAdi: 'Mısır',
          ekimTarihi: '2025-04-10',
          hasatTarihi: '2025-09-15',
          araziBuyuklugu: 7.5,
          durum: 'Planlandı',
          notlar: 'Bahar ekimi için hazırlık',
          beklenenVerim: 550,
        ),
      ]);
    }

    final forestAreas = await getForestAreas();
    if (forestAreas.isEmpty) {
      await saveForestAreas([
        ForestArea(
          id: '1',
          alan: 'Kuzey Yamaç Ormanı',
          buyukluk: 12.3,
          agacTuru: 'Meşe, Çam',
          bakimTarihi: '2024-08-15',
          durum: 'İyi',
          notlar: 'Düzenli bakım yapılıyor',
        ),
        ForestArea(
          id: '2',
          alan: 'Güney Orman Bölgesi',
          buyukluk: 8.7,
          agacTuru: 'Kavak, Söğüt',
          bakimTarihi: '2024-09-20',
          durum: 'Orta',
          notlar: 'Budama işlemi gerekli',
        ),
      ]);
    }

    final weather = await getWeatherData();
    if (weather.isEmpty) {
      await saveWeatherData([
        WeatherData(
          tarih: '2024-12-15',
          sicaklik: 8,
          nem: 65,
          durum: 'Bulutlu',
          tavsiye: 'Tarla işleri için uygun',
          ruzgarHizi: 12,
          yagisOlasiligi: '%30',
        ),
        WeatherData(
          tarih: '2024-12-16',
          sicaklik: 5,
          nem: 80,
          durum: 'Yağmurlu',
          tavsiye: 'Dış işlerden kaçının',
          ruzgarHizi: 18,
          yagisOlasiligi: '%85',
        ),
      ]);
    }

    final pests = await getPestRecords();
    if (pests.isEmpty) {
      await savePestRecords([
        PestRecord(
          id: '1',
          mahsul: 'Buğday',
          baslik: 'Yaprak biti gözlemi',
          tur: 'Zararlı',
          tarih: '2024-12-10',
          siddet: 'Orta',
          notlar: 'Kenarlarda yoğunlaşma var, izleme sürüyor',
        ),
      ]);
    }

    final animals = await getLivestock();
    if (animals.isEmpty) {
      await saveLivestock([
        LivestockAnimal(
          id: '1',
          ad: 'Süt İnek 1',
          kulakNo: 'TR44 123456',
          tur: 'Sığır',
          sonAsiTarihi: '2024-11-01',
          sonrakiAsiTarihi: '2025-01-01',
          notlar: 'Brusella aşısı tamamlandı',
        ),
      ]);
    }

    final appointments = await getAppointments();
    if (appointments.isEmpty) {
      await saveAppointments([
        AppointmentRecord(
          id: '1',
          baslik: 'Tarla Ziyareti',
          tarih: '2024-12-20',
          saat: '10:30',
          konum: 'Arguvan Merkez',
          durum: 'Beklemede',
          notlar: 'Ziraat mühendisi ile kontrol',
        ),
      ]);
    }

    final anns = await getAnnouncements();
    if (anns.isEmpty) {
      await saveAnnouncements([
        AnnouncementItem(
          id: '1',
          baslik: 'ÇKS Güncelleme Duyurusu',
          icerik: 'ÇKS başvuruları 31 Aralık tarihine kadar uzatılmıştır.',
          tarih: '2024-12-01',
          kategori: 'Duyuru',
        ),
        AnnouncementItem(
          id: '2',
          baslik: 'Toprak Analizi Eğitimi',
          icerik: '25 Aralık’ta ücretsiz eğitim düzenlenecektir.',
          tarih: '2024-12-05',
          kategori: 'Eğitim',
        ),
      ]);
    }

    final prices = await getMarketPrices();
    if (prices.isEmpty) {
      await saveMarketPrices([
        MarketPriceItem(
          id: '1',
          urun: 'Buğday',
          birim: 'kg',
          fiyat: 9.80,
          tarih: '2024-12-15',
        ),
        MarketPriceItem(
          id: '2',
          urun: 'Mısır',
          birim: 'kg',
          fiyat: 7.40,
          tarih: '2024-12-15',
        ),
      ]);
    }
  }
}
