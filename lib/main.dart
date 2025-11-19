import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Providers
import 'presentation/providers/theme_provider.dart';

// Views
import 'views/splash/splash_screen.dart';
import 'views/auth/login_screen.dart';
import 'views/auth/register_screen.dart';
import 'views/notes/notes_list_screen.dart';
import 'views/notes/note_form_screen.dart';
import 'views/settings/settings_screen.dart';

// Utils
import 'utils/constants.dart';
import 'injection/injection.dart';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Setup dependency injection (GetIt)
    await setupInjection();

    // Initialize SharedPreferences
    final sharedPreferences = await SharedPreferences.getInstance();

    runApp(
      ProviderScope(
        child: PersonalNotesApp(sharedPreferences: sharedPreferences),
      ),
    );
  }, (error, stackTrace) {
    debugPrint('Uncaught error: $error\n$stackTrace');
  });
}

class PersonalNotesApp extends ConsumerWidget {
  final SharedPreferences sharedPreferences;

  const PersonalNotesApp({super.key, required this.sharedPreferences});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Notes',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/notes': (context) => const NotesListScreen(),
        '/note-form': (context) => const NoteFormScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => const SplashScreen(),
        );
      },
    );
  }
}
