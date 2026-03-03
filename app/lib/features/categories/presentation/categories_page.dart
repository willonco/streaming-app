import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/models/movie.dart';
import '../../../core/services/api_service.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final ApiService _apiService = ApiService();
  
  final List<Map<String, dynamic>> _categories = [
    {'name': 'Ação', 'icon': Icons.flash_on, 'color': Colors.orange},
    {'name': 'Comédia', 'icon': Icons.sentiment_very_satisfied, 'color': Colors.yellow},
    {'name': 'Drama', 'icon': Icons.theater_comedy, 'color': Colors.purple},
    {'name': 'Terror', 'icon': Icons.horror, 'color': Colors.red},
    {'name': 'Ficção', 'icon': Icons.rocket_launch, 'color': Colors.blue},
    {'name': 'Romance', 'icon': Icons.favorite, 'color': Colors.pink},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.netflixBlack,
      appBar: AppBar(
        backgroundColor: AppTheme.netflixBlack,
        title: const Text('Categorias', style: TextStyle(color: Colors.white)),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          return _CategoryCard(
            name: category['name'],
            icon: category['icon'],
            color: category['color'],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _CategoryContentPage(category: category['name']),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.name,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.8),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(height: 8),
              Text(name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryContentPage extends StatefulWidget {
  final String category;
  const _CategoryContentPage({required this.category});

  @override
  State<_CategoryContentPage> createState() => _CategoryContentPageState();
}

class _CategoryContentPageState extends State<_CategoryContentPage> {
  final ApiService _apiService = ApiService();
  List<Movie> _movies = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    try {
      final data = await _apiService.getPopularMovies();
      setState(() {
        _movies = (data['results'] as List? ?? []).map((j) => Movie.fromJson(j)).toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.netflixBlack,
      appBar: AppBar(
        backgroundColor: AppTheme.netflixBlack,
        title: Text(widget.category, style: const TextStyle(color: Colors.white)),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppTheme.netflixRed))
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.55,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _movies.length,
              itemBuilder: (context, index) {
                final movie = _movies[index];
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: AppTheme.netflixDarkGray,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: movie.posterUrl.isNotEmpty
                        ? Image.network(movie.posterUrl, fit: BoxFit.cover)
                        : const Center(child: Icon(Icons.movie, color: Colors.white54)),
                  ),
                );
              },
            ),
    );
  }
}
