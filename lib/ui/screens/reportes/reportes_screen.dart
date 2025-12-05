import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../models/reporte.dart';
import '../../../services/reporte_service.dart';


class ReportesScreen extends StatefulWidget {
  const ReportesScreen({super.key});

  @override
  State<ReportesScreen> createState() => _ReportesScreenState();
}

class _ReportesScreenState extends State<ReportesScreen> {
  List<Reporte> _reportes = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _cargarReportes();
  }

  Future<void> _cargarReportes() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await ReporteService.getMisReportes();

    if (!mounted) return;

    if (result['success']) {
      setState(() {
        _reportes = result['reportes'];
        _isLoading = false;
      });
    } else {
      setState(() {
        _errorMessage = result['message'];
        _isLoading = false;
      });
    }
  }

  int get _totalEnviados => _reportes.where((r) => r.estado == 'Enviado').length;
  int get _totalPendientes => _reportes.where((r) => r.estado == 'Pendiente').length;
  int get _totalRiesgoAlto => _reportes.where((r) => r.riesgo.toLowerCase() == 'alto').length;

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFF39A2E);
    const deepOrange = Color(0xFFF07A09);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F3),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _cargarReportes,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _errorMessage != null
                  ? _buildError()
                  : _buildContent(orange, deepOrange),
        ),
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
          const SizedBox(height: 16),
          Text(
            _errorMessage!,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _cargarReportes,
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF39A2E)),
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(Color orange, Color deepOrange) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [orange, deepOrange],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(20)),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Reportes ambientales",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "${_reportes.length} reportes encontrados",
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 400.ms).moveY(begin: 20, end: 0),

          const SizedBox(height: 20),

          // KPIs
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              _KpiCard(title: "Total", value: "${_reportes.length}"),
              _KpiCard(title: "Enviados", value: "$_totalEnviados"),
              _KpiCard(title: "Pendientes", value: "$_totalPendientes"),
              _KpiCard(title: "Riesgo alto", value: "$_totalRiesgoAlto"),
            ],
          ).animate().fadeIn(duration: 500.ms).moveY(begin: 10, end: 0),

          const SizedBox(height: 25),

          // Botones de acción
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _cargarReportes,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text("Actualizar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.download_rounded, color: deepOrange),
                  label: Text("Exportar CSV",
                      style: TextStyle(color: deepOrange)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: deepOrange),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ).animate().fadeIn(duration: 500.ms).moveY(begin: 20, end: 0),

          const SizedBox(height: 25),

          const Text(
            "Últimos reportes",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Lista de reportes
          if (_reportes.isEmpty)
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  Icon(Icons.description_outlined, size: 64, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  const Text(
                    'No hay reportes disponibles',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
            )
          else
            Column(
              children: List.generate(_reportes.length, (i) {
                final r = _reportes[i];
                return _ReporteCard(r: r)
                    .animate(delay: Duration(milliseconds: 100 * i))
                    .fadeIn(duration: const Duration(milliseconds: 400))
                    .addEffect(
                      MoveEffect(
                        begin: const Offset(0, 30),
                        end: Offset.zero,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOutCubic,
                      ),
                    );
              }),
            ),
        ],
      ),
    );
  }
}

/// =============================
/// Widgets auxiliares
/// =============================

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  const _KpiCard({required this.title, required this.value});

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
          Text(value,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }
}

class _ReporteCard extends StatelessWidget {
  final Reporte r;
  const _ReporteCard({required this.r});

  Color _colorRiesgo(String riesgo) {
    switch (riesgo.toLowerCase()) {
      case "alto":
      case "crítico":
        return Colors.red.shade700;
      case "medio":
        return Colors.orange.shade600;
      default:
        return Colors.green.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final riesgoColor = _colorRiesgo(r.riesgo);
    final estadoColor =
        r.estado == 'Enviado' ? Colors.green.shade700 : Colors.grey.shade600;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icono circular del riesgo
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: riesgoColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.warning_rounded, color: riesgoColor),
          ),
          const SizedBox(width: 12),

          // Datos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(r.zona.nombre,
                    style:
                        const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text("PM2.5: ${r.pm25Promedio}  ·  PM10: ${r.pm10Promedio}",
                    style: const TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    _Badge(text: r.riesgo, color: riesgoColor),
                    const SizedBox(width: 6),
                    _Badge(text: r.estado, color: estadoColor),
                  ],
                ),
              ],
            ),
          ),

          // Fecha
          Text(
            r.fechaReporte,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;
  const _Badge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
      ),
    );
  }
}
