import 'package:base_flutter/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(FetchTvShows());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Home Page')),
        body: Center(
            child: BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
          if (state is HomeLoading) {
            return const CircularProgressIndicator();
          } else if (state is HomeLoaded) {
            return ListView.builder(
              itemCount: state.tvShows.length,
              itemBuilder: (context, index) {
                return Card(
                    child: ListTile(
                  title: Text(state.tvShows[index].title),
                  subtitle: Text(state.tvShows[index].year.toString()),
                ));
              },
            );
          } else if (state is HomeError) {
            return Text(state.message);
          } else {
            return Container();
          }
        })));
  }
}
