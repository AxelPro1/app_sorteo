import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_colors.dart';
import 'timer_provider.dart'; // Importa el provider que creamos

class LiveTimerCard extends ConsumerWidget {
  const LiveTimerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Escuchamos el stream en tiempo real
    final countdownAsync = ref.watch(countdownProvider);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.hourglass_bottom_rounded, color: AppColors.goldAccent, size: 20),
              SizedBox(width: 8),
              Text(
                'SORTEO EN',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Renderizamos el tiempo dependiendo del estado del Stream
          countdownAsync.when(
            data: (duration) {
              // padLeft garantiza que siempre haya 2 dígitos (ej. "09" en vez de "9")
              final days = duration.inDays.toString().padLeft(2, '0');
              final hours = (duration.inHours % 24).toString().padLeft(2, '0');
              final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
              final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildTimeColumn(days, 'DÍAS'),
                  _buildTimeSeparator(),
                  _buildTimeColumn(hours, 'HORAS'),
                  _buildTimeSeparator(),
                  _buildTimeColumn(minutes, 'MIN'),
                  _buildTimeSeparator(),
                  _buildTimeColumn(seconds, 'SEG'),
                ],
              );
            },
            // Mientras carga el primer segundo, mostramos un diseño estático vacío
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.goldAccent),
            ),
            error: (error, stack) => const Text('Error al cargar tiempo', style: TextStyle(color: Colors.red)),
          ),
          const SizedBox(height: 24),
          
          const Text(
            'Fecha del sorteo: 18 de septiembre de 2026',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.goldAccent,
            fontSize: 36,
            fontWeight: FontWeight.w300,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSeparator() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 16.0),
      child: Text(
        ':',
        style: TextStyle(color: AppColors.textSecondary, fontSize: 24, fontWeight: FontWeight.w300),
      ),
    );
  }
}