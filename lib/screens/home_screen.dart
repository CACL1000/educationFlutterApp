import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Módulos de Estudo'),
        actions: [
          // Botão de perfil/logout (placeholder)
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Mensagem de boas-vindas
          Text(
            'Olá, Estudante!',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Escolha um módulo para começar:',
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
          const SizedBox(height: 24),

          // Módulo 1: Introdução
          _buildModuleCard(
            context,
            title: 'Introdução às Finanças',
            subtitle: 'Conceitos básicos sobre dinheiro e valor.',
            icon: FontAwesomeIcons.piggyBank,
            color: Colors.blueAccent,
            route: '/modulo1', // Rota futura
          ),

          // Módulo 2: Orçamento Pessoal
          _buildModuleCard(
            context,
            title: 'Orçamento Pessoal',
            subtitle: 'Como controlar gastos e economizar.',
            icon: FontAwesomeIcons.chartLine,
            color: Colors.orangeAccent,
            route: '/modulo2', // Rota futura
          ),

          // Módulo 3: Investimentos
          _buildModuleCard(
            context,
            title: 'Investimentos',
            subtitle: 'Faça o seu dinheiro trabalhar para você.',
            icon: FontAwesomeIcons.seedling,
            color: Colors.green,
            route: '/modulo3', // Rota futura
          ),
        ],
      ),
      // Botão flutuante para Ranking 
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
           ScaffoldMessenger.of(context).showSnackBar(
             const SnackBar(content: Text('Ranking será implementado em breve!')),
           );
        },
        label: const Text('Ranking'),
        icon: const Icon(Icons.emoji_events),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
    );
  }

  // Widget customizado para os Cards 
  Widget _buildModuleCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required String route}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Aqui vamos navegar para o conteúdo do módulo
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Abrindo $title...')),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}