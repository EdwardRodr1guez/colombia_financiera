import 'package:equatable/equatable.dart';

/// Value Object que representa el método de notificación preferido
/// del usuario al suscribirse a un fondo.
enum NotificationMethodType { email, sms }

class NotificationMethod extends Equatable {
  final NotificationMethodType type;

  const NotificationMethod._(this.type);

  static const NotificationMethod email =
      NotificationMethod._(NotificationMethodType.email);
  static const NotificationMethod sms =
      NotificationMethod._(NotificationMethodType.sms);

  factory NotificationMethod.fromString(String value) {
    return switch (value.toLowerCase()) {
      'email' => NotificationMethod.email,
      'sms' => NotificationMethod.sms,
      _ => throw ArgumentError('Método de notificación inválido: $value'),
    };
  }

  String get label => switch (type) {
    NotificationMethodType.email => 'Email',
    NotificationMethodType.sms => 'SMS',
  };

  String get icon => switch (type) {
    NotificationMethodType.email => 'email',
    NotificationMethodType.sms => 'sms',
  };

  @override
  List<Object?> get props => [type];

  @override
  String toString() => label;
}
