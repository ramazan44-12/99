class AnnouncementItem {
  final String id;
  final String baslik;
  final String icerik;
  final String tarih; // YYYY-MM-DD
  final String kategori; // Duyuru, Eğitim, Uyarı

  AnnouncementItem({
    required this.id,
    required this.baslik,
    required this.icerik,
    required this.tarih,
    required this.kategori,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'baslik': baslik,
        'icerik': icerik,
        'tarih': tarih,
        'kategori': kategori,
      };

  factory AnnouncementItem.fromJson(Map<String, dynamic> json) => AnnouncementItem(
        id: json['id'],
        baslik: json['baslik'],
        icerik: json['icerik'],
        tarih: json['tarih'],
        kategori: json['kategori'],
      );
}
