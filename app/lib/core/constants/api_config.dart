class ApiConfig {
  // Backend API URL
  static const String baseUrl = 'http://localhost:3000/api';
  
  // TMDB Image Base URL
  static const String tmdbImageBase = 'https://image.tmdb.org/t/p';
  
  // Image sizes
  static const String posterSizeSmall = 'w185';
  static const String posterSizeMedium = 'w342';
  static const String posterSizeLarge = 'w500';
  static const String backdropSize = 'w780';
  
  // Helper methods
  static String getPosterUrl(String? path, {String size = 'w342'}) {
    if (path == null || path.isEmpty) return '';
    return '$tmdbImageBase/$size$path';
  }
  
  static String getBackdropUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    return '$tmdbImageBase/$backdropSize$path';
  }
}
