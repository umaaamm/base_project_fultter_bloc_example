import 'package:base_flutter/features/home/data/repositories/home_repository_impl.dart';
import 'package:base_flutter/features/home/domain/repositories/home_repository.dart';
import 'package:get_it/get_it.dart';
import '../../features/counter/domain/repositories/counter_repository.dart';
import '../../features/counter/data/repositories/counter_repository_impl.dart';
import 'package:dio/dio.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Repositories
  sl.registerLazySingleton<CounterRepository>(() => CounterRepositoryImpl());
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(dio: Dio()));
}
