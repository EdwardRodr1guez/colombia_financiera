import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';

/// Patrón Strategy: define la interfaz para enviar notificaciones.
///
/// Cada implementación concreta (Email, SMS) encapsula su lógica
/// de envío sin que el dominio conozca los detalles.
abstract class NotificationStrategy {
  /// Tipo de notificación que maneja esta estrategia.
  NotificationMethod get method;

  /// Envía una notificación al usuario sobre una operación en un fondo.
  Future<void> notify({
    required String fundName,
    required String operationType,
    required Money amount,
  });
}

/// Implementación de notificación por Email (simulada).
class EmailNotificationStrategy implements NotificationStrategy {
  @override
  NotificationMethod get method => NotificationMethod.email;

  @override
  Future<void> notify({
    required String fundName,
    required String operationType,
    required Money amount,
  }) async {
    // Simula envío de email con un delay
    await Future.delayed(const Duration(milliseconds: 300));
    
    // En producción: integrar con servicio de email
  }
}

/// Implementación de notificación por SMS (simulada).
class SmsNotificationStrategy implements NotificationStrategy {
  @override
  NotificationMethod get method => NotificationMethod.sms;

  @override
  Future<void> notify({
    required String fundName,
    required String operationType,
    required Money amount,
  }) async {
    // Simula envío de SMS con un delay
    // TODO: el strategy maneja peticiones asíncronas, pero el dominio no se preocupa por eso????
    await Future.delayed(const Duration(milliseconds: 300));
    // En producción: integrar con servicio de SMS
  }
}

/// Contexto del patrón Strategy: selecciona la estrategia adecuada.
class NotificationService {
  final Map<NotificationMethod, NotificationStrategy> _strategies;

  NotificationService({required List<NotificationStrategy> strategies})
    : _strategies = {for (final s in strategies) s.method: s};

  /// Factory con estrategias por defecto.
  factory NotificationService.withDefaults() => NotificationService(
    strategies: [EmailNotificationStrategy(), SmsNotificationStrategy()],
  );

  /// Envía notificación usando la estrategia correspondiente al [method].
  Future<void> send({
    required NotificationMethod method,
    required String fundName,
    required String operationType,
    required Money amount,
  }) async {
    final strategy = _strategies[method];
    if (strategy == null) {
      throw StateError('No hay estrategia para el método: $method');
    }
    await strategy.notify(
      fundName: fundName,
      operationType: operationType,
      amount: amount,
    );
  }
}
