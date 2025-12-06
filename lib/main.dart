import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart'; // Importação nova
import 'theme/app_colors.dart';

void main() {
  runApp(const MiAppEducativa());
}

class MiAppEducativa extends StatelessWidget {
  const MiAppEducativa({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mestre das Finanças', // Título traduzido
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
        textTheme: GoogleFonts.robotoTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(), // Rota atualizada
      },
    );
  }
}
