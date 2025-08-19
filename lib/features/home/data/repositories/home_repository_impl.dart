import 'package:base_flutter/features/home/domain/entities/TvShow.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final Dio dio;

  HomeRepositoryImpl({required this.dio});

  @override
  Future<List<TvShow>> getTvShows() async {
    try {
      final response =
          await dio.get("https://api.sampleapis.com/cartoons/cartoons2D");
      final data = response.data as List;
      return data.map((json) => TvShow.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Failed to fetch tv shows: $e");
    }
  }
}
