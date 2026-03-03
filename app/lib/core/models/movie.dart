class Movie {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final double voteAverage;
  final String mediaType;
  final String? releaseDate;

  Movie({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    required this.overview,
    required this.voteAverage,
    required this.mediaType,
    this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      overview: json['overview'] ?? '',
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      mediaType: json['media_type'] ?? 'movie',
      releaseDate: json['release_date'] ?? json['first_air_date'],
    );
  }

  String get posterUrl => posterPath != null 
      ? 'https://image.tmdb.org/t/p/w342$posterPath' 
      : '';
      
  String get backdropUrl => backdropPath != null 
      ? 'https://image.tmdb.org/t/p/w780$backdropPath' 
      : '';
      
  String get year => releaseDate?.split('-').first ?? '';
}
