import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';


class ReportesScreen extends StatefulWidget {
  const ReportesScreen({super.key});

  @override
  State<ReportesScreen> createState() => _ReportesScreenState();
}

class _ReportesScreenState extends State<ReportesScreen> {
  final List<Map<String, dynamic>> _reportes = [
    {
      'id': 'R-2401',
      'fecha': '2025-10-01',
      'zona': 'Centro',
      'riesgo': 'Alto',
      'pm25': 46,
      'ica': 82,
      'estado': 'Pendiente',
    },
    {
      'id': 'R-2402',
      'fecha': '2025-10-01',
      'zona': 'Norte',
      'riesgo': 'Medio',
      'pm25': 33,
      'ica': 70,
      'estado': 'Pendiente',
    },
    {
      'id': 'R-2403',
      'fecha': '2025-10-02',
      'zona': 'Equipetrol',
      'riesgo': 'Bajo',
      'pm25': 19,
      'ica': 50,
      'estado': 'Enviado',
    },
  ];

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFF39A2E);
    const deepOrange = Color(0xFFF07A09);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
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
          "Reportes ambientales",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 6),
        Text(
          "Listados y exportaciones (mock) · Santa Cruz",
          style: TextStyle(color: Colors.white70, fontSize: 13),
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
    children: const [
      _KpiCard(title: "Total", value: "6"),
      _KpiCard(title: "Enviados", value: "2"),
      _KpiCard(title: "Pendientes", value: "4"),
      _KpiCard(title: "Riesgo alto", value: "2"),
    ],
  ).animate().fadeIn(duration: 500.ms).moveY(begin: 10, end: 0),

  const SizedBox(height: 25),

  // Botones de acción
  Row(
    children: [
      Expanded(
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.refresh_rounded),
          label: const Text("Generar ahora"),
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
          icon: const Icon(Icons.download_rounded, color: deepOrange),
          label: const Text("Exportar CSV",
              style: TextStyle(color: deepOrange)),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: deepOrange),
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

  // ✅ Lista de reportes con animación individual (sin stagger)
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
        ),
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
  final Map<String, dynamic> r;
  const _ReporteCard({required this.r});

  Color _colorRiesgo(String riesgo) {
    switch (riesgo) {
      case "Alto":
        return Colors.red.shade700;
      case "Medio":
        return Colors.orange.shade600;
      default:
        return Colors.green.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    final riesgoColor = _colorRiesgo(r['riesgo']);
    final estadoColor =
        r['estado'] == 'Enviado' ? Colors.green.shade700 : Colors.grey.shade600;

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
                Text(r['zona'],
                    style:
                        const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text("PM2.5: ${r['pm25']}  ·  ICA: ${r['ica']}",
                    style: const TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    _Badge(text: r['riesgo'], color: riesgoColor),
                    const SizedBox(width: 6),
                    _Badge(text: r['estado'], color: estadoColor),
                  ],
                ),
              ],
            ),
          ),

          // Fecha
          Text(
            r['fecha'].toString().split('-').sublist(1).join('/'),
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
