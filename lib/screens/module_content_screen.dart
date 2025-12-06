import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../theme/app_colors.dart';

class ModuleContentScreen extends StatefulWidget {
  // Recibimos el objeto Módulo como parámetro
  final Module module;

  const ModuleContentScreen({super.key, required this.module});

  @override
  State<ModuleContentScreen> createState() => _ModuleContentScreenState();
}

class _ModuleContentScreenState extends State<ModuleContentScreen> {
  // Controlador para el PageView (carrusel de páginas)
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.module.title),
      ),
      body: Column(
        children: [
          // Indicador de progreso (Barra lineal superior)
          LinearProgressIndicator(
            value: (_currentPage + 1) / (widget.module.lessons.length + 1),
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
          ),
          
          // Área principal de contenido
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.module.lessons.length + 1, // +1 para la pantalla final de "Ir al Quiz"
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                // Si aún hay lecciones, mostramos la tarjeta de lección
                if (index < widget.module.lessons.length) {
                  return _buildLessonCard(widget.module.lessons[index]);
                } 
                // Si es la última página, mostramos la invitación al Quiz
                else {
                  return _buildQuizStartCard();
                }
              },
            ),
          ),
          
          // Indicadores de página (puntos abajo) y botones de navegación
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Botón Atrás
                if (_currentPage > 0)
                  TextButton(
                    onPressed: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Text('Anterior', style: TextStyle(color: Colors.grey)),
                  )
                else
                  const SizedBox(width: 80), // Espacio vacío para mantener alineación

                // Indicador de texto (ej: 1/4)
                Text(
                  '${_currentPage + 1} / ${widget.module.lessons.length + 1}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                // Botón Siguiente
                if (_currentPage < widget.module.lessons.length)
                  TextButton(
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Text('Próximo', style: TextStyle(color: AppColors.primary)),
                  )
                else
                  const SizedBox(width: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget para construir la tarjeta de contenido educativo
  Widget _buildLessonCard(Lesson lesson) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lesson.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 24),
          // Aquí renderizamos el texto con saltos de línea y buen tamaño
          Text(
            lesson.content,
            style: const TextStyle(
              fontSize: 18,
              height: 1.5, // Espaciado entre líneas para mejor lectura
              color: AppColors.textDark,
            ),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 30),
          const Center(
            child: Icon(Icons.menu_book_rounded, size: 80, color: Colors.grey),
          )
        ],
      ),
    );
  }

  // Widget para la tarjeta final que invita al Quiz
  Widget _buildQuizStartCard() {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.quiz, size: 100, color: AppColors.primary),
          const SizedBox(height: 24),
          const Text(
            'Hora do Quiz!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Vamos testar o que você aprendeu neste módulo.',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          ElevatedButton.icon(
            onPressed: () {
              // Aquí navegaremos a la pantalla del Quiz (siguiente paso)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Navegando para o Quiz... (Próximo Commit)')),
              );
            },
            icon: const Icon(Icons.play_arrow),
            label: const Text('INICIAR AVALIAÇÃO'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}