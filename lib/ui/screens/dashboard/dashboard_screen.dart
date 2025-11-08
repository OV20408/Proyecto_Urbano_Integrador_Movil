import 'package:flutter/material.dart';
import '../reportes/reportes_screen.dart';
import '../alertas/alertas_screen.dart';
import '../perfil/perfil_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    _DashboardHome(),     // Panel ambiental
    ReportesScreen(),     // Reportes
    AlertasScreen(),      // Alertas
    PerfilScreen(),       // Perfil
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      // 🔸 Barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFF07A09),
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: Colors.white,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: "Reportes"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_active_rounded), label: "Alertas"),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Perfil"),
        ],
      ),
    );
  }
}

/// =============================
/// Dashboard principal resumido
/// =============================
class _DashboardHome extends StatelessWidget {
  const _DashboardHome();

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFF39A2E);
    const deepOrange = Color(0xFFF07A09);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFF5E5), Color(0xFFFFF2DC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [orange, deepOrange],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Panel Ambiental — Santa Cruz",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 6),
                    Text("Resumen general de métricas ambientales",
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // KPI Cards
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: const [
                  _KpiCard(title: "ICA promedio", value: "58", subtitle: "Moderado"),
                  _KpiCard(title: "Zonas en alerta", value: "3", subtitle: "Centro, P3K"),
                  _KpiCard(title: "Alertas enviadas", value: "27", subtitle: "24h últimas"),
                  _KpiCard(title: "Quejas ciudadanas", value: "12", subtitle: "24h últimas"),
                ],
              ),
              const SizedBox(height: 30),

              // Últimas alertas (versión reducida)
              const Text("Alertas recientes", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              Column(
                children: const [
                  _AlertCard(zone: "Centro", pollutant: "PM2.5", level: "Alto", time: "10:35"),
                  _AlertCard(zone: "Equipetrol", pollutant: "NO₂", level: "Medio", time: "09:50"),
                  _AlertCard(zone: "Plan 3,000", pollutant: "PM10", level: "Alto", time: "Ayer"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// =============================
/// Widgets reutilizables
/// =============================
class _KpiCard extends StatelessWidget {
  final String title, value, subtitle;
  const _KpiCard({required this.title, required this.value, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87)),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final String zone, pollutant, level, time;
  const _AlertCard({required this.zone, required this.pollutant, required this.level, required this.time});

  @override
  Widget build(BuildContext context) {
    Color color = level == "Alto"
        ? Colors.orange.shade800
        : (level == "Medio" ? Colors.orange.shade400 : Colors.green);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(zone, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(pollutant, style: TextStyle(color: color)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(level, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
              Text(time, style: const TextStyle(color: Colors.black45, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
