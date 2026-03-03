import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/models/movie.dart';
import '../../../core/services/api_service.dart';
import 'widgets/netflix_banner.dart';
import 'widgets/netflix_carousel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _apiService = ApiService();
  List<Movie> _trending = [];
  List<Movie> _movies = [];
  List<Movie> _tvShows = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    try {
      final trendingData = await _apiService.getTrending();
      final moviesData = await _apiService.getPopularMovies();
      final tvData = await _apiService.getPopularTVShows();
      
      setState(() {
        _trending = (trendingData['results'] as List? ?? []).map((j) => Movie.fromJson(j)).toList();
        _movies = (moviesData['results'] as List? ?? []).map((j) => Movie.fromJson(j)).toList();
        _tvShows = (tvData['results'] as List? ?? []).map((j) => Movie.fromJson(j)).toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.netflixBlack,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            backgroundColor: AppTheme.netflixBlack,
            floating: true,
            title: Row(
              children: [
                const Text(
                  'NETFLIX',
                  style: TextStyle(
                    color: AppTheme.netflixRed,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                const Spacer(),
                IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: AppTheme.netflixRed,
                  child: Text('U', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
                const SizedBox(width: 16),
              ],
            ),
          ),
          // Content
          if (_isLoading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator(color: AppTheme.netflixRed)),
            )
          else ...[
            // Banner
            SliverToBoxAdapter(
              child: _trending.isNotEmpty
                  ? NetflixBanner(movie: _trending.first)
                  : const SizedBox(height: 400),
            ),
            // Carousels
            SliverToBoxAdapter(
              child: NetflixCarousel(
                title: 'Em Alta',
                movies: _trending,
                isLarge: true,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(
              child: NetflixCarousel(
                title: 'Filmes Populares',
                movies: _movies,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(
              child: NetflixCarousel(
                title: 'Séries Populares',
                movies: _tvShows,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ],
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.netflixBlack,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: const BottomNavigationBar(
        backgroundColor: Colors.transparent,
        selectedItemColor: Colors.white,
        unselectedItemColor: AppTheme.netflixDarkGray,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Em Breve'),
          BottomNavigationBarItem(icon: Icon(Icons.download), label: 'Downloads'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }
}
