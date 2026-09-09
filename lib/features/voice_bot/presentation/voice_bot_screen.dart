import 'package:flutter/material.dart';

class VoiceBotScreen extends StatefulWidget {
  const VoiceBotScreen({super.key});

  @override
  State<VoiceBotScreen> createState() => _VoiceBotScreenState();
}

class _VoiceBotScreenState extends State<VoiceBotScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
      lowerBound: 0.95,
      upperBound: 1.1,
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
      if (_isListening) {
        _pulseController.repeat(reverse: true);
      } else {
        _pulseController.stop();
        _pulseController.value = 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Tap-to-Speak Voice Assistant',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ScaleTransition(
              scale: _pulseController,
              child: FloatingActionButton.large(
                heroTag: 'voice-mic',
                onPressed: _toggleListening,
                child: Icon(_isListening ? Icons.mic : Icons.mic_none),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _isListening ? 'Listening...' : 'Tap microphone to start',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                _StatusChip(label: 'සිංහල: සවන්දෙමින්...'),
                _StatusChip(label: 'தமிழ்: கேட்கிறேன்...'),
                _StatusChip(label: 'English: Listening...'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(label));
  }
}
