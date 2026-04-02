class OfferCardData {
  const OfferCardData({
    required this.id,
    required this.line1,
    required this.line2,
    required this.imageUrl,
    this.isCalendarIcon = false,
  });

  final String id;
  /// السطر الأول (مثل: الباقة الفضية -)
  final String line1;
  /// السطر الثاني (مثل: ٢٠٪ خصم)
  final String line2;
  final String imageUrl;
  final bool isCalendarIcon;
}
