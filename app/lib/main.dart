import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/home_page.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/register_page.dart';
import 'features/search/presentation/search_page.dart';
import 'features/profile/presentation/profile_page.dart';
import 'features/favorites/presentation/favorites_page.dart';
import 'features/player/presentation/player_page.dart';
import 'features/categories/presentation/categories_page.dart';
import 'features/coming_soon/presentation/coming_soon_page.dart';
import 'features/downloads/presentation/downloads_page.dart';

void main() {
  runApp(const StreamingApp());
}

class StreamingApp extends StatelessWidget {
  const StreamingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streaming',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/search': (context) => const SearchPage(),
        '/profile': (context) => const ProfilePage(),
        '/favorites': (context) => const FavoritesPage(),
        '/categories': (context) => const CategoriesPage(),
        '/coming-soon': (context) => const ComingSoonPage(),
        '/downloads': (context) => const DownloadsPage(),
        '/player': (context) {
          final args = ModalRoute.of(context)?.settings.arguments as Map<String, String>?;
          return PlayerPage(title: args?['title'] ?? 'Player', url: args?['url'] ?? '');
        },
      },
    );
  }
}
