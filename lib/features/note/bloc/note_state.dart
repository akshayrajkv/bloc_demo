part of 'note_bloc.dart';

@immutable
sealed class NoteState {}

final class NoteInitial extends NoteState {}

class NoteLoadingState extends NoteState{}

class NoteLodedState extends NoteState{
final String note;

NoteLodedState({required this.note});
}

class NoteErrorState extends NoteState{
final String error;
  NoteErrorState({required this.error});
}
