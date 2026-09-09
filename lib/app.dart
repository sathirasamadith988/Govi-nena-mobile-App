import 'package:flutter/material.dart';

import 'features/auth/presentation/auth_placeholder_screen.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'features/profit_calc/presentation/profit_calc_screen.dart';
import 'features/voice_bot/presentation/voice_bot_screen.dart';
import 'features/yield_tracker/presentation/yield_tracker_screen.dart';

class GovinenaApp extends StatelessWidget {
  const GovinenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Govinena',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const GovinenaHomeShell(),
    );
  }
}

class GovinenaHomeShell extends StatefulWidget {
  const GovinenaHomeShell({super.key});

  @override
  State<GovinenaHomeShell> createState() => _GovinenaHomeShellState();
}

class _GovinenaHomeShellState extends State<GovinenaHomeShell> {
  int _selectedIndex = 0;

  late final List<Widget> _screens = const <Widget>[
    DashboardScreen(),
    VoiceBotScreen(),
    ProfitCalcScreen(),
    YieldTrackerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Govinena'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Auth',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AuthPlaceholderScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.mic_none_outlined),
            selectedIcon: Icon(Icons.mic),
            label: 'Voice Bot',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Profit',
          ),
          NavigationDestination(
            icon: Icon(Icons.agriculture_outlined),
            selectedIcon: Icon(Icons.agriculture),
            label: 'Yield',
          ),
        ],
      ),
    );
  }
}
