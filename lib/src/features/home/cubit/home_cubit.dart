import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  // TODO: inject your use-case / repository here
  // final GetHomeUseCase _getHome;

  HomeCubit(
    // this._getHome,
  ) : super(const HomeInitial());

  Future<void> loadHome() async {
    emit(const HomeLoading());
    try {
      // final result = await _getHome();
      // result.fold(
      //   (failure) => emit(HomeError(message: failure.message)),
      //   (data)    => emit(HomeLoaded(data: data)),
      // );
      emit(const HomeLoaded());
    } catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }
}
