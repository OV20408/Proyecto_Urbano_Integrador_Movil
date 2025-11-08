import 'package:flutter/material.dart';

class AlertDetail extends StatelessWidget {
  final Map<String, dynamic> alerta;
  const AlertDetail({super.key, required this.alerta});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 50,
              height: 5,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Text(
            alerta["titulo"],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(alerta["mensaje"],
              style:
                  const TextStyle(fontSize: 14, color: Colors.black54)),
          const SizedBox(height: 20),
          _info("Zona", alerta["zona"]),
          _info("Fuente", alerta["fuente"]),
          _info("Fecha", alerta["fecha"]),
          _info("Valor", "${alerta["valor"]} (umbral ${alerta["umbral"]})"),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF43A047),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cerrar"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text.rich(
          TextSpan(
            text: "$label: ",
            style:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(
                    fontWeight: FontWeight.normal, color: Colors.black54),
              ),
            ],
          ),
        ),
      );
}

