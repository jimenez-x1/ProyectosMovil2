class Movie {
  final int id;
  final String title;
  final String originalTitle;
  final String overview;
  final String posterPath;
  final double voteAverage;

  Movie({
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.voteAverage,
  });

  String get fullPosterImg {
    if (posterPath.isEmpty) return '';
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  factory Movie.fromMap(Map<String, dynamic> json) => Movie(
        id: json['id'] ?? 0,
        title: json['title'] ?? '',
        originalTitle: json['original_title'] ?? '',
        overview: json['overview'] ?? '',
        posterPath: json['poster_path'] ?? '',
        voteAverage: (json['vote_average'] ?? 0).toDouble(),
      );
}
