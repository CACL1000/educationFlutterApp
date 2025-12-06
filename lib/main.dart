import 'package:flutter/material.dart';
//pantalla de inicio

void main() {
  runApp(const MiAppEducativa());
}

class MiAppEducativa extends StatelessWidget {
  const MiAppEducativa({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Educativo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        primarySwatch: Colors.indigo,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
      ),
      // Rutas de navegación
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaPlaceholder(), // Temporal
        '/home': (context) => const PantallaPlaceholder(), // Temporal
        '/creditos': (context) => const PantallaPlaceholder(), // Temporal
      },
    );
  }
}

// Widget temporal para que la app no de error al compilar
class PantallaPlaceholder extends StatelessWidget {
  const PantallaPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Construcción')),
      body: const Center(child: Text('Pantalla en desarrollo')),
    );
  }
}
