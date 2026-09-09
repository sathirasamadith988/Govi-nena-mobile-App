import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/telemetry_metric.dart';

// Replace this mock provider with a StreamProvider once backend telemetry APIs
// are connected.
final telemetryProvider = Provider<List<TelemetryMetric>>((Ref ref) {
  return const <TelemetryMetric>[
    TelemetryMetric(
      title: 'Soil NPK',
      value: '120-45-60',
      unit: 'mg/kg',
      iconName: 'npk',
    ),
    TelemetryMetric(
      title: 'Soil pH',
      value: '6.8',
      unit: 'pH',
      iconName: 'ph',
    ),
    TelemetryMetric(
      title: 'Moisture',
      value: '34',
      unit: '%',
      iconName: 'moisture',
    ),
    TelemetryMetric(
      title: 'Micro-weather',
      value: '28°C | RH 76% | Wind 8 km/h',
      unit: 'Live',
      iconName: 'weather',
    ),
  ];
});
