part of 'counterbloc_bloc.dart';

@immutable
sealed class CounterblocState {}

final class CounterblocInitial extends CounterblocState {}

class CounterState extends CounterblocState {
  final int counterValue;
  CounterState(this.counterValue);
}
