import 'package:base_flutter/features/home/domain/entities/TvShow.dart';

abstract class HomeRepository {
  Future<List<TvShow>> getTvShows();
}
