part of 'counterbloc_bloc.dart';

@immutable
sealed class CounterblocEvent {}

class CounterIncrementEvent extends CounterblocEvent{}

class CounterDecrementEvent extends CounterblocEvent{}
