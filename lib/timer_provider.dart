import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Definimos la fecha exacta del sorteo (18 de septiembre de 2026)
final targetDateProvider = Provider<DateTime>((ref) {
  return DateTime(2026, 9, 18, 0, 0, 0); 
});

// 2. Creamos un Stream que emite el tiempo restante cada 1 segundo
final countdownProvider = StreamProvider<Duration>((ref) {
  final targetDate = ref.watch(targetDateProvider);
  
  return Stream.periodic(const Duration(seconds: 1), (_) {
    final now = DateTime.now();
    
    // Si la fecha actual ya superó la fecha del sorteo, detenemos el contador en 0
    if (now.isAfter(targetDate)) {
      return Duration.zero; 
    }
    
    return targetDate.difference(now);
  });
});