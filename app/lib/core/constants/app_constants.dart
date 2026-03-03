class AppConstants {
  static const String appName = 'Streaming App';
  static const String apiBaseUrl = 'http://localhost:3000/api';
  
  // Categories
  static const List<String> categories = [
    'filmes',
    'series', 
    'animes',
    'novelas',
    'live',
  ];
  
  // Search debounce
  static const int searchDebounceMs = 300;
}
