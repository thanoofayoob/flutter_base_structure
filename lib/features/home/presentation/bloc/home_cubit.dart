import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/home_repository.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final PostEntity post;

  const HomeLoaded(this.post);

  @override
  List<Object?> get props => [post];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  HomeCubit(this.repository) : super(const HomeInitial());

  Future<void> fetchData() async {
    emit(const HomeLoading());
    final result = await repository.getDummyPost();

    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (post) => emit(HomeLoaded(post)),
    );
  }
}
