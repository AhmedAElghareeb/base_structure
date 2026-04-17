part of 'home_cubit.dart';

/// Sealed base class for all Home states.
/// Add new states by extending this class.
sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

/// Initial / idle state — emitted right after the cubit is created.
final class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Emitted while an async operation is in progress.
final class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Emitted when data is successfully loaded.
final class HomeLoaded extends HomeState {
  // TODO: replace with your actual data model
  // final YourModel data;
  const HomeLoaded(/*{required this.data}*/);

  // @override
  // List<Object?> get props => [data];
}

/// Emitted when an error occurs.
final class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}
