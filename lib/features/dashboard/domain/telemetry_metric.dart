class TelemetryMetric {
  const TelemetryMetric({
    required this.title,
    required this.value,
    required this.unit,
    required this.iconName,
  });

  final String title;
  final String value;
  final String unit;
  final String iconName;
}
