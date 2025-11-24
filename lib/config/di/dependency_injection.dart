import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';

/// Simple dependency injection container
class DependencyInjection {
  static final DependencyInjection _instance = DependencyInjection._internal();
  
  factory DependencyInjection() => _instance;
  
  DependencyInjection._internal();
  
  // Repositories
  late final AuthRepository authRepository = AuthRepositoryImpl();
  
  // Add more repositories as needed
}

// Global instance for easy access
final di = DependencyInjection(); 