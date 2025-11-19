import 'package:get_it/get_it.dart';
import '../data/datasources/notes_local_datasource.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../data/repositories/notes_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/notes_repository.dart';

final getIt = GetIt.instance;

Future<void> setupInjection() async {
  // Data sources
  getIt.registerLazySingleton<NotesLocalDataSource>(
    () => NotesLocalDataSourceImpl(),
  );

  // Repositories
  getIt.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(getIt<NotesLocalDataSource>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<NotesLocalDataSource>()),
  );

  // Initialize database
  await getIt<NotesLocalDataSource>().initDatabase();
}
