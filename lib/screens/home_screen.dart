import 'package:flutter/material.dart';
import '../widgets/ui.dart';

class HomeScreen extends StatefulWidget {
  static const route = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int heartRate = 62;
  int respRate = 20;
  int bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          GradientHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children:  [
                    CircleAvatar(radius: 18, backgroundColor: Colors.white, child: Icon(Icons.person)),
                    SizedBox(width: 10),
                    Text('Buenos días, Paloma!', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                    Spacer(),
                    IconButton(
                      icon: const Icon(Icons.power_settings_new, color: Colors.white),
                      onPressed: () {
                      // Navegar de nuevo al login y eliminar las pantallas previas
                        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                      },
                    ),
                    SizedBox(width: 12),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: const [
                              Text('STRESS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                              SizedBox(height: 8),
                              Text('🙂  😐  ☹️', style: TextStyle(fontSize: 20)),
                              Text('Estimación simple'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              const Text('HR | RESP', style: TextStyle(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('$heartRate', style: const TextStyle(fontSize: 48, color: Colors.green)),
                                  const SizedBox(width: 8),
                                  const Text('bpm'),
                                  const SizedBox(width: 12),
                                  Text('$respRate', style: const TextStyle(fontSize: 36, color: Colors.blue)),
                                  const SizedBox(width: 6),
                                  const Text('rpm'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.location_on_outlined),
                    title: const Text('Encontrá centros médicos cercanos'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('SOS presionado (demo)')));
                  },
                  child: Container(
                    width: 92,
                    height: 92,
                    decoration: const BoxDecoration(
                      color: Color(0xFFB73A3A),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text('S.O.S', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: bottomIndex,
        onDestinationSelected: (i) => setState(() => bottomIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Historial'),
          NavigationDestination(icon: Icon(Icons.emergency_share_outlined), label: 'Emergencia'),
          NavigationDestination(icon: Icon(Icons.self_improvement_outlined), label: 'Meditación'),
        ],
      ),
    );
  }
}
