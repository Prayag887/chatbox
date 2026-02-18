import 'package:flutter/foundation.dart';

/// A simple service locator for manual dependency injection.
///
/// In a larger app, we might use `get_it`, but for this clean architecture
/// example with strict "No Riverpod/Bloc/GetX" rules, a singleton locator
/// or inherited widget approach works well. We'll use a singleton for simplicity
/// in accessing repositories from ViewModels.
class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() => _instance;

  ServiceLocator._internal();

  // Registries
  final Map<Type, dynamic> _services = {};

  void register<T>(T instance) {
    if (_services.containsKey(T)) {
      debugPrint('Warning: Overwriting registration for type $T');
    }
    _services[T] = instance;
  }

  T get<T>() {
    final service = _services[T];
    if (service == null) {
      throw Exception('Service of type $T not found in ServiceLocator');
    }
    return service;
  }

  /// Clears all registered services (useful for testing)
  void reset() {
    _services.clear();
  }
}
