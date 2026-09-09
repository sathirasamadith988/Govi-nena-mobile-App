import 'package:flutter/material.dart';

class YieldTrackerScreen extends StatelessWidget {
  const YieldTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Yield Tracker module scaffolded.\nReady for crop/yield history integration.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
