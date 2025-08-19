part of 'home_bloc.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<TvShow> tvShows;

  HomeLoaded(this.tvShows);
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
