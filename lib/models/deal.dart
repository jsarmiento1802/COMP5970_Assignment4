class Deal {
  final String dealID;
  final String title;
  final String salePrice;
  final String normalPrice;
  final String savings;
  final String metacriticScore;
  final String steamRatingPercent;
  final String steamRatingText;
  final String releaseDate;
  final String thumb;
  final String storeName;
  final String dealRating;

  Deal({
    required this.dealID,
    required this.title,
    required this.salePrice,
    required this.normalPrice,
    required this.savings,
    required this.metacriticScore,
    required this.steamRatingPercent,
    required this.steamRatingText,
    required this.releaseDate,
    required this.thumb,
    required this.storeName,
    required this.dealRating,
  });

  factory Deal.fromJson(Map<String, dynamic> json, Map<int, String> storeMap) {
    final storeID = int.tryParse(json['storeID']?.toString() ?? '') ?? 0;
    final releaseDateEpoch =
        int.tryParse(json['releaseDate']?.toString() ?? '0') ?? 0;

    return Deal(
      dealID: json['dealID']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Unknown Title',
      salePrice: json['salePrice']?.toString() ?? '0.00',
      normalPrice: json['normalPrice']?.toString() ?? '0.00',
      savings: json['savings']?.toString() ?? '0',
      metacriticScore: json['metacriticScore']?.toString() ?? '0',
      steamRatingPercent: json['steamRatingPercent']?.toString() ?? '0',
      steamRatingText: json['steamRatingText']?.toString() ?? '',
      releaseDate: releaseDateEpoch > 0
          ? DateTime.fromMillisecondsSinceEpoch(releaseDateEpoch * 1000)
              .toIso8601String()
              .split('T')
              .first
          : 'Unknown',
      thumb: json['thumb']?.toString() ?? '',
      storeName: storeMap[storeID] ?? 'Unknown Store',
      dealRating: json['dealRating']?.toString() ?? '0',
    );
  }

  double get savingsPercent => double.tryParse(savings) ?? 0;
  double get salePriceValue => double.tryParse(salePrice) ?? 0;
  double get normalPriceValue => double.tryParse(normalPrice) ?? 0;
  int get metacriticScoreValue => int.tryParse(metacriticScore) ?? 0;
  int get steamRatingPercentValue => int.tryParse(steamRatingPercent) ?? 0;
  double get dealRatingValue => double.tryParse(dealRating) ?? 0;

  bool get isFree => salePriceValue == 0;

  String get formattedSalePrice =>
      isFree ? 'FREE' : '\$${salePriceValue.toStringAsFixed(2)}';

  String get formattedNormalPrice =>
      '\$${normalPriceValue.toStringAsFixed(2)}';

  String get formattedSavings => '${savingsPercent.round()}% off';
}
