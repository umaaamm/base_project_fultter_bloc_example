import 'package:base_flutter/features/home/domain/entities/TvShow.dart';
import 'package:base_flutter/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<FetchTvShows>(_onFetchHome);
  }

  Future<void> _onFetchHome(FetchTvShows event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final shows = await repository.getTvShows();
      emit(HomeLoaded(shows));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
