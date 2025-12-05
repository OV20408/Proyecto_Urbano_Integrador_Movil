import 'package:flutter/material.dart';
import '../reportes/reportes_screen.dart';
import '../alertas/alertas_screen.dart';
import '../perfil/perfil_screen.dart';
import '../../../services/open_meteo_service.dart';
import '../../../services/alerta_service.dart';
import '../../../models/alerta.dart';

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
class _DashboardHome extends StatefulWidget {
  const _DashboardHome();

  @override
  State<_DashboardHome> createState() => _DashboardHomeState();
}

class _DashboardHomeState extends State<_DashboardHome> {
  Map<String, dynamic>? _airQualityData;
  List<Alerta> _alertas = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // Cargar datos en paralelo
    final results = await Future.wait([
      OpenMeteoService.getAirQuality(),
      AlertaService.getMisAlertas(),
    ]);

    if (!mounted) return;

    final airQualityResult = results[0];
    final alertasResult = results[1];

    if (airQualityResult['success']) {
      setState(() {
        _airQualityData = airQualityResult;
      });
    }

    if (alertasResult['success']) {
      setState(() {
        _alertas = (alertasResult['alertas'] as List<Alerta>).take(3).toList();
      });
    }

    setState(() {
      _isLoading = false;
      if (!airQualityResult['success']) {
        _errorMessage = airQualityResult['message'];
      }
    });
  }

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
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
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
                      Text("Calidad del aire en tiempo real",
                          style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // KPI Cards
                if (_isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (_errorMessage != null)
                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.red.shade300),
                        const SizedBox(height: 12),
                        Text(_errorMessage!, style: const TextStyle(color: Colors.black54)),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _loadData,
                          style: ElevatedButton.styleFrom(backgroundColor: orange),
                          child: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  )
                else
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _KpiCard(
                        title: "PM2.5",
                        value: _airQualityData!['pm2_5'],
                        subtitle: "µg/m³",
                      ),
                      _KpiCard(
                        title: "PM10",
                        value: _airQualityData!['pm10'],
                        subtitle: "µg/m³",
                      ),
                      _KpiCard(
                        title: "Ozono (O₃)",
                        value: _airQualityData!['ozone'],
                        subtitle: "µg/m³",
                      ),
                      _KpiCard(
                        title: "NO₂",
                        value: _airQualityData!['nitrogen_dioxide'],
                        subtitle: "µg/m³",
                      ),
                    ],
                  ),
                const SizedBox(height: 30),

                // Últimas alertas
                const Text("Últimas alertas", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 10),
                
                if (_alertas.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(Icons.notifications_outlined, size: 48, color: Colors.grey.shade300),
                          const SizedBox(height: 8),
                          const Text('No hay alertas recientes', style: TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ),
                  )
                else
                  Column(
                    children: _alertas.map((alerta) {
                      return _AlertCardFromApi(alerta: alerta);
                    }).toList(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// =============================
/// Widgets reutilizables
/// =============================

class _AlertCardFromApi extends StatelessWidget {
  final Alerta alerta;
  
  const _AlertCardFromApi({required this.alerta});

  Color _getColorBySeverity(String severidad) {
    switch (severidad.toLowerCase()) {
      case "critical":
      case "crítico":
        return Colors.red.shade700;
      case "high":
      case "alto":
        return Colors.orange.shade700;
      case "medium":
      case "medio":
        return Colors.orange.shade400;
      case "low":
      case "bajo":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _formatTime(String fechaCreacion) {
    try {
      final fecha = DateTime.parse(fechaCreacion);
      final ahora = DateTime.now();
      final diferencia = ahora.difference(fecha);
      
      if (diferencia.inMinutes < 60) {
        return '${diferencia.inMinutes}m';
      } else if (diferencia.inHours < 24) {
        return '${diferencia.inHours}h';
      } else {
        return '${diferencia.inDays}d';
      }
    } catch (e) {
      return 'Reciente';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColorBySeverity(alerta.severidad);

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(alerta.zona.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(alerta.metrica, style: TextStyle(color: color, fontSize: 13)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                alerta.severidad.toUpperCase(),
                style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                _formatTime(alerta.fechaCreacion),
                style: const TextStyle(color: Colors.black45, fontSize: 12),
              ),
            ],
          ),
        ],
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
