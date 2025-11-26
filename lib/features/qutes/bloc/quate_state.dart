part of 'quate_bloc.dart';

@immutable
sealed class QuateState {}

final class QuateInitial extends QuateState {}

class QuateLoadingState extends QuateState {}

class QuateLodedState extends QuateState {
  final String quote;
  QuateLodedState({required this.quote});
}

class QuateErrorState extends QuateState{

  final String error;
  QuateErrorState({required this.error});
}
