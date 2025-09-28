class CropData {
  final String id;
  final String mahsulAdi;
  final String ekimTarihi;
  final String hasatTarihi;
  final double araziBuyuklugu;
  final String durum;
  final String notlar;
  final int beklenenVerim;

  CropData({
    required this.id,
    required this.mahsulAdi,
    required this.ekimTarihi,
    required this.hasatTarihi,
    required this.araziBuyuklugu,
    required this.durum,
    required this.notlar,
    required this.beklenenVerim,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'mahsulAdi': mahsulAdi,
    'ekimTarihi': ekimTarihi,
    'hasatTarihi': hasatTarihi,
    'araziBuyuklugu': araziBuyuklugu,
    'durum': durum,
    'notlar': notlar,
    'beklenenVerim': beklenenVerim,
  };

  factory CropData.fromJson(Map<String, dynamic> json) => CropData(
    id: json['id'],
    mahsulAdi: json['mahsulAdi'],
    ekimTarihi: json['ekimTarihi'],
    hasatTarihi: json['hasatTarihi'],
    araziBuyuklugu: json['araziBuyuklugu'],
    durum: json['durum'],
    notlar: json['notlar'],
    beklenenVerim: json['beklenenVerim'],
  );
}

class ForestArea {
  final String id;
  final String alan;
  final double buyukluk;
  final String agacTuru;
  final String bakimTarihi;
  final String durum;
  final String notlar;

  ForestArea({
    required this.id,
    required this.alan,
    required this.buyukluk,
    required this.agacTuru,
    required this.bakimTarihi,
    required this.durum,
    required this.notlar,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'alan': alan,
    'buyukluk': buyukluk,
    'agacTuru': agacTuru,
    'bakimTarihi': bakimTarihi,
    'durum': durum,
    'notlar': notlar,
  };

  factory ForestArea.fromJson(Map<String, dynamic> json) => ForestArea(
    id: json['id'],
    alan: json['alan'],
    buyukluk: json['buyukluk'],
    agacTuru: json['agacTuru'],
    bakimTarihi: json['bakimTarihi'],
    durum: json['durum'],
    notlar: json['notlar'],
  );
}