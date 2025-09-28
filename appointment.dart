class AppointmentRecord {
  final String id;
  final String baslik;
  final String tarih; // YYYY-MM-DD
  final String saat; // HH:mm
  final String konum;
  final String durum; // Beklemede, Onaylandı, Tamamlandı
  final String notlar;

  AppointmentRecord({
    required this.id,
    required this.baslik,
    required this.tarih,
    required this.saat,
    required this.konum,
    required this.durum,
    required this.notlar,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'baslik': baslik,
        'tarih': tarih,
        'saat': saat,
        'konum': konum,
        'durum': durum,
        'notlar': notlar,
      };

  factory AppointmentRecord.fromJson(Map<String, dynamic> json) => AppointmentRecord(
        id: json['id'],
        baslik: json['baslik'],
        tarih: json['tarih'],
        saat: json['saat'],
        konum: json['konum'],
        durum: json['durum'],
        notlar: json['notlar'],
      );
}
