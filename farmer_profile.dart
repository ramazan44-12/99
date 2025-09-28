class FarmerProfile {
  final String id;
  final String ad;
  final String soyad;
  final String telefon;
  final String adres;
  final double toplamArazi;
  final String mahsulTuru;
  final String kayitTarihi;

  FarmerProfile({
    required this.id,
    required this.ad,
    required this.soyad,
    required this.telefon,
    required this.adres,
    required this.toplamArazi,
    required this.mahsulTuru,
    required this.kayitTarihi,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'ad': ad,
    'soyad': soyad,
    'telefon': telefon,
    'adres': adres,
    'toplamArazi': toplamArazi,
    'mahsulTuru': mahsulTuru,
    'kayitTarihi': kayitTarihi,
  };

  factory FarmerProfile.fromJson(Map<String, dynamic> json) => FarmerProfile(
    id: json['id'],
    ad: json['ad'],
    soyad: json['soyad'],
    telefon: json['telefon'],
    adres: json['adres'],
    toplamArazi: json['toplamArazi'],
    mahsulTuru: json['mahsulTuru'],
    kayitTarihi: json['kayitTarihi'],
  );
}