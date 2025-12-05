import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../models/alerta.dart';
import '../../../services/alerta_service.dart';

class AlertasScreen extends StatefulWidget {
  const AlertasScreen({super.key});

  @override
  State<AlertasScreen> createState() => _AlertasScreenState();
}

class _AlertasScreenState extends State<AlertasScreen> {
  List<Alerta> _alertas = [];
  bool _isLoading = true;
  String? _errorMessage;

  final Color orange = const Color(0xFFF39A2E);
  final Color deepOrange = const Color(0xFFF07A09);

  @override
  void initState() {
    super.initState();
    _cargarAlertas();
  }

  Future<void> _cargarAlertas() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await AlertaService.getMisAlertas();

    if (!mounted) return;

    if (result['success']) {
      setState(() {
        _alertas = result['alertas'];
        _isLoading = false;
      });
    } else {
      setState(() {
        _errorMessage = result['message'];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F3),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _cargarAlertas,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _errorMessage != null
                  ? _buildError()
                  : _buildContent(),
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
            onPressed: _cargarAlertas,
            style: ElevatedButton.styleFrom(backgroundColor: orange),
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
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
              borderRadius: BorderRadius.circular(20),
            ),
            padding:
                const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Alertas Ambientales",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "${_alertas.length} alertas encontradas",
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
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

          if (_alertas.isEmpty)
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  Icon(Icons.notifications_outlined,
                      size: 64, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  const Text(
                    'No hay alertas disponibles',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
            )
          else ...[
            const Text("Últimas alertas",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // Lista de alertas
            Column(
              children: List.generate(_alertas.length, (i) {
                final alerta = _alertas[i];
                return _AlertaCard(
                  alerta: alerta,
                  orange: orange,
                  deepOrange: deepOrange,
                  onTap: () => _openDetail(context, alerta),
                )
                    .animate(delay: Duration(milliseconds: 100 * i))
                    .fadeIn(duration: 400.ms)
                    .moveY(begin: 30, end: 0);
              }),
            ),
          ],
        ],
      ),
    );
  }

  void _openDetail(BuildContext context, Alerta alerta) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _AlertaDetail(alerta: alerta),
    );
  }
}

class _AlertaCard extends StatelessWidget {
  final Alerta alerta;
  final Color orange, deepOrange;
  final VoidCallback onTap;

  const _AlertaCard({
    required this.alerta,
    required this.orange,
    required this.deepOrange,
    required this.onTap,
  });

  Color _colorSeveridad(String severidad) {
    switch (severidad.toLowerCase()) {
      case "critical":
      case "crítico":
        return Colors.red.shade700;
      case "high":
      case "alto":
        return Colors.orange.shade600;
      case "medium":
      case "medio":
        return Colors.amber.shade600;
      case "low":
      case "bajo":
        return Colors.green.shade600;
      default:
        return Colors.grey.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorSeveridad(alerta.severidad);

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
                      Text(alerta.titulo,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(alerta.zona.nombre,
                          style: const TextStyle(
                              fontSize: 13, color: Colors.black54)),
                    ],
                  ),
                ),
                _Badge(text: alerta.estado, color: 
                    alerta.estado == 'resolved' ? Colors.green.shade700 : Colors.grey.shade700),
              ],
            ),
            const SizedBox(height: 12),
            Text(alerta.mensaje,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: Colors.black87)),
            const SizedBox(height: 12),
            Row(
              children: [
                _Badge(text: alerta.severidad.toUpperCase(), color: color),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${alerta.metrica}: ${alerta.valorMedido} (umbral: ${alerta.umbral})',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AlertaDetail extends StatelessWidget {
  final Alerta alerta;

  const _AlertaDetail({required this.alerta});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  alerta.titulo,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _DetailRow(label: 'Zona', value: alerta.zona.nombre),
          _DetailRow(label: 'Severidad', value: alerta.severidad),
          _DetailRow(label: 'Estado', value: alerta.estado),
          _DetailRow(label: 'Fuente', value: alerta.fuente),
          const Divider(height: 24),
          const Text('Medición',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _DetailRow(label: 'Métrica', value: alerta.metrica),
          _DetailRow(label: 'Valor medido', value: '${alerta.valorMedido} µg/m³'),
          _DetailRow(label: 'Umbral', value: '${alerta.umbral} µg/m³'),
          const Divider(height: 24),
          const Text('Mensaje',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(alerta.mensaje),
          const SizedBox(height: 16),
          if (alerta.observaciones != null) ...[
            const Text('Observaciones',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(alerta.observaciones!),
          ],
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, color: Colors.black87),
            ),
          ),
          Expanded(
            child: Text(value,
                style: const TextStyle(color: Colors.black54)),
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
