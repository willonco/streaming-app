import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/movie.dart';

class NetflixCarousel extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final bool isLarge;

  const NetflixCarousel({
    super.key,
    required this.title,
    required this.movies,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: isLarge ? 220 : 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return _MovieThumbnail(movie: movie, isLarge: isLarge);
            },
          ),
        ),
      ],
    );
  }
}

class _MovieThumbnail extends StatelessWidget {
  final Movie movie;
  final bool isLarge;

  const _MovieThumbnail({required this.movie, this.isLarge = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      width: isLarge ? 150 : 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppTheme.netflixDarkGray,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: movie.posterUrl.isNotEmpty
            ? Image.network(
                movie.posterUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _Placeholder(),
              )
            : _Placeholder(),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.netflixDarkGray,
      child: const Center(
        child: Icon(Icons.movie, color: Colors.white54, size: 32),
      ),
    );
  }
}
