class MarketPriceItem {
  final String id;
  final String urun;
  final String birim; // kg, lt, adet
  final double fiyat; // TL
  final String tarih; // YYYY-MM-DD

  MarketPriceItem({
    required this.id,
    required this.urun,
    required this.birim,
    required this.fiyat,
    required this.tarih,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'urun': urun,
        'birim': birim,
        'fiyat': fiyat,
        'tarih': tarih,
      };

  factory MarketPriceItem.fromJson(Map<String, dynamic> json) => MarketPriceItem(
        id: json['id'],
        urun: json['urun'],
        birim: json['birim'],
        fiyat: (json['fiyat'] as num).toDouble(),
        tarih: json['tarih'],
      );
}
