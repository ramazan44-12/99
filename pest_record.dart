class PestRecord {
  final String id;
  final String mahsul;
  final String baslik;
  final String tur; // 'Zararlı' veya 'Hastalık'
  final String tarih; // YYYY-MM-DD
  final String siddet; // Düşük / Orta / Yüksek
  final String notlar;

  PestRecord({
    required this.id,
    required this.mahsul,
    required this.baslik,
    required this.tur,
    required this.tarih,
    required this.siddet,
    required this.notlar,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'mahsul': mahsul,
        'baslik': baslik,
        'tur': tur,
        'tarih': tarih,
        'siddet': siddet,
        'notlar': notlar,
      };

  factory PestRecord.fromJson(Map<String, dynamic> json) => PestRecord(
        id: json['id'],
        mahsul: json['mahsul'],
        baslik: json['baslik'],
        tur: json['tur'],
        tarih: json['tarih'],
        siddet: json['siddet'],
        notlar: json['notlar'],
      );
}
