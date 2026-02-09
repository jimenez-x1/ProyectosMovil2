import 'movie.dart';

class PopularResponse {
  final List<Movie> results;

  PopularResponse({required this.results});

  factory PopularResponse.fromJson(Map<String, dynamic> json) {
    final List list = json['results'] ?? [];
    return PopularResponse(
      results: list.map((e) => Movie.fromMap(e)).toList(),
    );
  }
}
