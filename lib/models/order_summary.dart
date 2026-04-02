class OrderSummary {
  const OrderSummary({
    required this.id,
    required this.serviceName,
    required this.dateLabel,
    required this.totalLabel,
    required this.statusLabel,
  });

  final String id;
  final String serviceName;
  final String dateLabel;
  final String totalLabel;
  final String statusLabel;
}
