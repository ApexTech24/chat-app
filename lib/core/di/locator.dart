import 'package:get_it/get_it.dart';
import '../../services/firebase_auth_service.dart';
import '../../services/firestore_service.dart';
import '../../repositories/user_repository.dart';
import '../../repositories/chat_repository.dart';

final locator = GetIt.instance;

void setupLocator() {
  // Services
  locator.registerLazySingleton(() => FirebaseAuthService());
  locator.registerLazySingleton(() => FirestoreService());

  // Repositories
  locator.registerLazySingleton(() => UserRepository());
  locator.registerLazySingleton(() => ChatRepository());
}