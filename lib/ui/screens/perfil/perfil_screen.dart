import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  final Color orange = const Color(0xFFF39A2E);
  final Color deepOrange = const Color(0xFFF07A09);

  // --- Datos de usuario ---
  String nombre = "Usuario";
  String email = "usuario@email.com";
  String telefono = "+591 7xx xxx xx";
  String organizacion = "Alcaldía SCZ";
  String rol = "Analista";
  String ciudad = "Santa Cruz de la Sierra";

  // --- Seguridad ---
  String pwdActual = "";
  String pwdNueva = "";
  String pwdConfirm = "";

  // --- Preferencias ---
  String idioma = "es";
  bool darkMode = false;
  bool notifEmail = true;
  bool notifWhatsapp = false;
  String zonaDefecto = "Equipetrol";
  double umbralPM25 = 55;

  double get _pwdScore {
    final s = pwdNueva;
    double score = 0;
    if (s.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(s)) score++;
    if (RegExp(r'[a-z]').hasMatch(s)) score++;
    if (RegExp(r'\d').hasMatch(s)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(s)) score++;
    return score;
  }

  String get _pwdLabel {
    const labels = ["Muy débil", "Débil", "Media", "Fuerte", "Muy fuerte"];
    return labels[_pwdScore.clamp(1, 5).toInt() - 1];
  }

  Color get _pwdColor {
    const colors = [
      Colors.red,
      Colors.orange,
      Colors.amber,
      Colors.lightGreen,
      Colors.green
    ];
    return colors[_pwdScore.clamp(1, 5).toInt() - 1];
  }

  void _guardarCambios() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Cambios guardados (mock).")),
    );
  }

  void _actualizarPassword() {
    if (pwdNueva != pwdConfirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Las contraseñas no coinciden.")),
      );
      return;
    }
    if (_pwdScore < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text(
                "La contraseña es muy débil. Usa mayúsculas, números y símbolos.")),
      );
      return;
    }
    setState(() {
      pwdActual = "";
      pwdNueva = "";
      pwdConfirm = "";
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Contraseña actualizada (mock).")),
    );
  }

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
              // --- Header ---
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
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(
                        "https://api.dicebear.com/9.x/initials/svg?seed=${Uri.encodeComponent(nombre)}",
                      ),
                      backgroundColor: Colors.white,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Perfil de usuario",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text(
                            "Gestiona tu información, seguridad y preferencias",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms).moveY(begin: 20, end: 0),

              const SizedBox(height: 25),

              // --- Información personal ---
              _buildSection(
                title: "Información personal",
                child: Column(
                  children: [
                    _input("Nombre completo", nombre,
                        (v) => setState(() => nombre = v)),
                    _input("Correo electrónico", email,
                        (v) => setState(() => email = v)),
                    _input("Teléfono", telefono,
                        (v) => setState(() => telefono = v)),
                    _input("Organización", organizacion,
                        (v) => setState(() => organizacion = v)),
                    _dropdown("Rol", rol, ["Analista", "Operador", "Administrador", "Auditor"],
                        (v) => setState(() => rol = v)),
                    _input("Ciudad", ciudad,
                        (v) => setState(() => ciudad = v)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // --- Seguridad ---
              _buildSection(
                title: "Seguridad",
                child: Column(
                  children: [
                    _input("Contraseña actual", pwdActual,
                        (v) => setState(() => pwdActual = v),
                        obscure: true),
                    _input("Contraseña nueva", pwdNueva,
                        (v) => setState(() => pwdNueva = v),
                        obscure: true),
                    // Barra de fuerza
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: _pwdScore / 5,
                            color: _pwdColor,
                            backgroundColor: Colors.grey.shade200,
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text("Fortaleza: $_pwdLabel",
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                    _input("Confirmar contraseña", pwdConfirm,
                        (v) => setState(() => pwdConfirm = v),
                        obscure: true),
                    const SizedBox(height: 10),
                    _gradientButton("Actualizar contraseña", _actualizarPassword),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // --- Preferencias ---
              _buildSection(
                title: "Preferencias",
                child: Column(
                  children: [
                    _dropdown("Idioma", idioma, ["es", "en"],
                        (v) => setState(() => idioma = v)),
                    _input("Zona por defecto", zonaDefecto,
                        (v) => setState(() => zonaDefecto = v)),
                    _inputNumber("Umbral personal PM2.5 (µg/m³)", umbralPM25,
                        (v) => setState(() => umbralPM25 = v)),
                    const SizedBox(height: 10),
                    _toggle("Modo oscuro (UI)", darkMode,
                        (v) => setState(() => darkMode = v)),
                    _toggle("Notificaciones por email", notifEmail,
                        (v) => setState(() => notifEmail = v)),
                    _toggle("Notificaciones por WhatsApp", notifWhatsapp,
                        (v) => setState(() => notifWhatsapp = v)),
                    const SizedBox(height: 16),
                    _gradientButton("Guardar preferencias", _guardarCambios),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.orange.shade100),
        boxShadow: [
          BoxShadow(
              color: Colors.orange.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _input(String label, String value, Function(String) onChanged,
      {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        ),
        controller: TextEditingController(text: value)
          ..selection = TextSelection.fromPosition(
              TextPosition(offset: value.length)),
        onChanged: onChanged,
      ),
    );
  }

  Widget _inputNumber(
      String label, double value, Function(double) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        controller:
            TextEditingController(text: value.toStringAsFixed(0)),
        onChanged: (v) =>
            onChanged(double.tryParse(v) ?? value),
      ),
    );
  }

  Widget _dropdown(
      String label, String value, List<String> options, Function(String) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        value: value,
        items: options
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: (v) => onChanged(v ?? value),
      ),
    );
  }

  Widget _toggle(String label, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(label),
      activeColor: deepOrange,
      value: value,
      onChanged: onChanged,
    );
  }

  Widget _gradientButton(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [orange, deepOrange]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: onPressed,
        child: Text(text,
            style:
                const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
