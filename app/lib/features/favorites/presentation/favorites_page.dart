import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/models/movie.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // Mock favorites - in production, fetch from API/Local storage
  final List<Movie> _favorites = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.netflixBlack,
      appBar: AppBar(
        backgroundColor: AppTheme.netflixBlack,
        title: const Text(
          'Minha Lista',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: _favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: AppTheme.netflixDarkGray,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Sua lista está vazia',
                    style: TextStyle(
                      color: AppTheme.netflixLightGray,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Adicione filmes e séries para assistir depois',
                    style: TextStyle(
                      color: AppTheme.netflixDarkGray,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.55,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final movie = _favorites[index];
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: AppTheme.netflixDarkGray,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: movie.posterUrl.isNotEmpty
                              ? Image.network(
                                  movie.posterUrl,
                                  fit: BoxFit.cover,
                                )
                              : const Center(
                                  child: Icon(Icons.movie, color: Colors.white54),
                                ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            movie.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
