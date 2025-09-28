class WeatherData {
  final String tarih;
  final int sicaklik;
  final int nem;
  final String durum;
  final String tavsiye;
  final int ruzgarHizi;
  final String yagisOlasiligi;

  WeatherData({
    required this.tarih,
    required this.sicaklik,
    required this.nem,
    required this.durum,
    required this.tavsiye,
    required this.ruzgarHizi,
    required this.yagisOlasiligi,
  });

  Map<String, dynamic> toJson() => {
    'tarih': tarih,
    'sicaklik': sicaklik,
    'nem': nem,
    'durum': durum,
    'tavsiye': tavsiye,
    'ruzgarHizi': ruzgarHizi,
    'yagisOlasiligi': yagisOlasiligi,
  };

  factory WeatherData.fromJson(Map<String, dynamic> json) => WeatherData(
    tarih: json['tarih'],
    sicaklik: json['sicaklik'],
    nem: json['nem'],
    durum: json['durum'],
    tavsiye: json['tavsiye'],
    ruzgarHizi: json['ruzgarHizi'],
    yagisOlasiligi: json['yagisOlasiligi'],
  );
}