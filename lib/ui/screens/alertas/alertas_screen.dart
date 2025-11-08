import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'alert_detail.dart';

class AlertasScreen extends StatefulWidget {
  const AlertasScreen({super.key});

  @override
  State<AlertasScreen> createState() => _AlertasScreenState();
}

class _AlertasScreenState extends State<AlertasScreen> {
  final List<Map<String, dynamic>> _alertas = [
    {
      "id": "A-1001",
      "titulo": "PM2.5 elevado en 2do anillo Norte",
      "mensaje": "El modelo anticipa excedencia en 3 horas.",
      "severidad": "Alta",
      "zona": "2do anillo Norte",
      "fuente": "Modelo",
      "fecha": "2025-10-25 14:30",
      "valor": 48,
      "umbral": 35,
      "estado": "Abierto",
    },
    {
      "id": "A-1002",
      "titulo": "NO₂ cerca a polo industrial",
      "mensaje": "Incremento sostenido 24h (percentil P95 alto).",
      "severidad": "Media",
      "zona": "Paila",
      "fuente": "API",
      "fecha": "2025-10-24 09:10",
      "valor": 80,
      "umbral": 70,
      "estado": "Reconocido",
    },
    {
      "id": "A-1003",
      "titulo": "O₃ alto en Equipetrol",
      "mensaje": "Pico en franja 12:00–16:00 según predicción.",
      "severidad": "Crítica",
      "zona": "Equipetrol",
      "fuente": "Modelo",
      "fecha": "2025-10-26 12:20",
      "valor": 182,
      "umbral": 160,
      "estado": "Abierto",
    },
  ];

  final Color orange = const Color(0xFFF39A2E);
  final Color deepOrange = const Color(0xFFF07A09);

  @override
  Widget build(BuildContext context) {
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
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [orange, deepOrange],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Alertas ambientales",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Alertas recientes del sistema · Santa Cruz",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .addEffect(
                    MoveEffect(
                      begin: const Offset(0, 20),
                      end: Offset.zero,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOutCubic,
                    ),
                  ),

              const SizedBox(height: 25),

              const Text("Últimas alertas",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // Lista de alertas
              Column(
                children: List.generate(_alertas.length, (i) {
                  final a = _alertas[i];
                  return _AlertaCard(
                    data: a,
                    orange: orange,
                    deepOrange: deepOrange,
                    onTap: () => _openDetail(context, a),
                  )
                      .animate(delay: Duration(milliseconds: 100 * i))
                      .fadeIn(duration: 400.ms)
                      .moveY(begin: 30, end: 0);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, Map<String, dynamic> alerta) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AlertDetail(alerta: alerta),
    );
  }
}

class _AlertaCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final Color orange, deepOrange;
  final VoidCallback onTap;

  const _AlertaCard({
    required this.data,
    required this.orange,
    required this.deepOrange,
    required this.onTap,
  });

  Color _colorSeveridad(String s) {
    switch (s) {
      case "Crítica":
        return Colors.red.shade700;
      case "Alta":
        return Colors.orange.shade600;
      case "Media":
        return Colors.amber.shade600;
      default:
        return Colors.green.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorSeveridad(data["severidad"]);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.orange.shade100),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.warning_amber_rounded, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data["titulo"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(data["mensaje"],
                      style: const TextStyle(
                          fontSize: 13, color: Colors.black54)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _Badge(text: data["severidad"], color: color),
                      const SizedBox(width: 6),
                      _Badge(
                          text: data["estado"],
                          color: Colors.grey.shade700),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(data["fecha"],
                style: const TextStyle(
                    color: Colors.black45, fontSize: 11)),
          ],
        ),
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
