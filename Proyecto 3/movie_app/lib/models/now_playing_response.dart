import 'movie.dart';

class NowPlayingResponse {
  final List<Movie> results;

  NowPlayingResponse({required this.results});

  factory NowPlayingResponse.fromJson(Map<String, dynamic> json) {
    final List list = json['results'] ?? [];
    return NowPlayingResponse(
      results: list.map((e) => Movie.fromMap(e)).toList(),
    );
  }
}
