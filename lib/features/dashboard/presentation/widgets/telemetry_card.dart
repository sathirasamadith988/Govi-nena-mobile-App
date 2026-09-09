import 'package:flutter/material.dart';

import '../../domain/telemetry_metric.dart';

class TelemetryCard extends StatelessWidget {
  const TelemetryCard({super.key, required this.metric});

  final TelemetryMetric metric;

  IconData _resolveIcon(String iconName) {
    switch (iconName) {
      case 'npk':
        return Icons.grass;
      case 'ph':
        return Icons.science_outlined;
      case 'moisture':
        return Icons.water_drop_outlined;
      case 'weather':
        return Icons.cloud_outlined;
      default:
        return Icons.sensors_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(_resolveIcon(metric.iconName), size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    metric.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    metric.value,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    metric.unit,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
