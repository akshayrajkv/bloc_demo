part of 'navigation_bloc.dart';

@immutable
sealed class NavigationEvent {}

class ChangeTabEvent extends NavigationEvent{
  final int index;
  ChangeTabEvent({required this.index});
}
