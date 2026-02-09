import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/now_playing_response.dart';
import '../models/popular_response.dart';
import '../models/movie.dart';

class MoviesProvider extends ChangeNotifier {
  final String _baseUrl = 'api.themoviedb.org';
  final String _language = 'es-ES';

  // 🔑 Pega aquí tu API KEY v3 de TMDb
  final String _apiKey = 'c69cddb700171e202bed74ff2e7cdba9';

  List<Movie> nowPlaying = [];
  List<Movie> popularMovies = [];

  int _popularPage = 0;
  bool _isLoadingPopular = false;

  MoviesProvider() {
    getNowPlayingMovies();
    getPopularMovies();
  }

  Future<String> _getJsonData(String endpoint, [int page = 1]) async {
    final url = Uri.https(_baseUrl, endpoint, {
      'api_key': _apiKey,
      'language': _language,
      'page': '$page',
    });

    final response = await http.get(url);
    return response.body;
  }

  Future<void> getNowPlayingMovies() async {
    final jsonData = await _getJsonData('3/movie/now_playing');
    final resp = NowPlayingResponse.fromJson(json.decode(jsonData));
    nowPlaying = resp.results;
    notifyListeners();
  }

  Future<void> getPopularMovies() async {
    if (_isLoadingPopular) return;
    _isLoadingPopular = true;

    _popularPage++;
    final jsonData = await _getJsonData('3/movie/popular', _popularPage);
    final resp = PopularResponse.fromJson(json.decode(jsonData));

    popularMovies = [...popularMovies, ...resp.results];

    _isLoadingPopular = false;
    notifyListeners();
  }
}
