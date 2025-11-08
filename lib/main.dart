import 'package:flutter/material.dart';
import 'ui/screens/login/login_screen.dart';
import 'ui/screens/dashboard/dashboard_screen.dart'; // la crearemos luego

void main() {
  runApp(const IntegradorUrbanoApp());
}

class IntegradorUrbanoApp extends StatelessWidget {
  const IntegradorUrbanoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Integrador Urbano',
      debugShowCheckedModeBanner: false,

      // 🎨 Tema base
      theme: ThemeData(
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF39A2E),
        ),
        useMaterial3: true,
      ),

      // 🧭 Rutas de navegación
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        // más adelante puedes añadir:
        // '/reportes': (context) => const ReportesScreen(),
        // '/alertas': (context) => const AlertasScreen(),
      },
    );
  }
}
