class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.priceLabel,
    required this.durationLabel,
    required this.imageUrl,
    this.iconHint,
  });

  final String id;
  final String title;
  final String description;
  final String priceLabel;
  final String durationLabel;
  final String imageUrl;
  final String? iconHint;
}
