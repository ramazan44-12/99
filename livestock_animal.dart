class LivestockAnimal {
  final String id;
  final String ad;
  final String kulakNo;
  final String tur; // Sığır, Koyun, Keçi, Kanatlı, vb.
  final String sonAsiTarihi; // YYYY-MM-DD
  final String sonrakiAsiTarihi; // YYYY-MM-DD
  final String notlar;

  LivestockAnimal({
    required this.id,
    required this.ad,
    required this.kulakNo,
    required this.tur,
    required this.sonAsiTarihi,
    required this.sonrakiAsiTarihi,
    required this.notlar,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'ad': ad,
        'kulakNo': kulakNo,
        'tur': tur,
        'sonAsiTarihi': sonAsiTarihi,
        'sonrakiAsiTarihi': sonrakiAsiTarihi,
        'notlar': notlar,
      };

  factory LivestockAnimal.fromJson(Map<String, dynamic> json) => LivestockAnimal(
        id: json['id'],
        ad: json['ad'],
        kulakNo: json['kulakNo'],
        tur: json['tur'],
        sonAsiTarihi: json['sonAsiTarihi'],
        sonrakiAsiTarihi: json['sonrakiAsiTarihi'],
        notlar: json['notlar'],
      );
}
