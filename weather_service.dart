import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:yeil_balant/models/weather_data.dart';

/// Fetches weather forecast data from Meteoroloji Genel Müdürlüğü (MGM) for a given province.
///
/// Notes:
/// - Some MGM endpoints may enforce CORS or require access credentials on web. This
///   service is defensive: it fails gracefully and returns an empty list when the
///   remote is unreachable or the response format is unexpected.
/// - The mapping heuristics below try common MGM field names (hadise, enYuksekSicaklik, nem)
///   and provide fallbacks so the app doesn't crash if the schema changes.
class MgmWeatherService {
  static const String _baseUrl = 'https://servis.mgm.gov.tr/api';

  /// Fetch 3-5 day forecast for the given province (e.g., 'Malatya').
  Future<List<WeatherData>> fetchProvinceForecast({String province = 'Malatya'}) async {
    try {
      // Example (commonly used) endpoint pattern for provinces. If MGM updates the path,
      // adjust here. Response is expected to be a list-like JSON.
      final uri = Uri.parse('$_baseUrl/tahmin/il?il=$province');
      final res = await http.get(uri);
      if (res.statusCode != 200) return [];

      final decoded = jsonDecode(res.body);

      // Response can be either a list or a map containing a list under a key.
      final List<dynamic> items;
      if (decoded is List) {
        items = decoded;
      } else if (decoded is Map && decoded.values.isNotEmpty && decoded.values.first is List) {
        items = (decoded.values.first as List);
      } else {
        return [];
      }

      final now = DateTime.now();
      int i = 0;
      return items.map((raw) {
        i += 1;
        final m = (raw is Map) ? raw : <String, dynamic>{};

        // Heuristics for fields
        String durum = _asString(m['hadise']) ?? _asString(m['durum']) ?? 'Belirsiz';
        final int sicaklik = _asInt(m['enYuksekSicaklik']) ?? _asInt(m['sicaklik']) ?? _asInt(m['max']) ?? 0;
        final int nem = _asInt(m['nem']) ?? _asInt(m['ortaNem']) ?? _asInt(m['minNem']) ?? 60;
        final int ruzgar = _asInt(m['ruzgarHizi']) ?? _asInt(m['ruzgar']) ?? 10;

        // Yağış olasılığı often comes as percentage or probability
        String yagis = _asString(m['yagisIhtimali']) ?? _asString(m['yagisOlasiligi']) ?? _percentString(_asInt(m['yagis']) ?? _asInt(m['yagisIhtimaliYuzde']) ?? 0);

        // Tarih field name varies; fallback to sequential days
        String tarih = _asString(m['tarih']) ?? _asString(m['gun']) ?? _asString(m['date']) ?? _fmtDate(now.add(Duration(days: i - 1)));

        return WeatherData(
          tarih: tarih,
          sicaklik: sicaklik,
          nem: nem,
          durum: durum,
          tavsiye: _agriAdvice(durum, yagis, sicaklik),
          ruzgarHizi: ruzgar,
          yagisOlasiligi: yagis,
        );
      }).toList();
    } catch (_) {
      // Swallow and return empty list; UI will keep existing cached data
      return [];
    }
  }

  String _fmtDate(DateTime d) {
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return '${d.year}-$mm-$dd';
  }

  String _percentString(int v) => '%${v.clamp(0, 100)}';

  String _agriAdvice(String durum, String yagis, int sicaklik) {
    final wet = (yagis.contains('%') ? int.tryParse(yagis.replaceAll('%', '')) ?? 0 : 0) > 50;
    if (wet) return 'Yağış ihtimali yüksek, saha işlerini planlayın';
    if (sicaklik <= 0) return 'Don riski var, hassas bitkileri koruyun';
    if (durum.toLowerCase().contains('rüzgar')) return 'Rüzgarlı, ilaçlamadan kaçının';
    if (durum.toLowerCase().contains('yağmur')) return 'Yağışlı, sulamayı erteleyin';
    if (durum.toLowerCase().contains('kar')) return 'Kar yağışı, dış işleri sınırlayın';
    return 'Tarla çalışmaları için uygun koşullar';
  }

  String? _asString(dynamic v) => v == null ? null : '$v';
  int? _asInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    if (v is double) return v.round();
    if (v is String) return int.tryParse(v);
    return null;
  }
}
