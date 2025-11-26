import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'note_event.dart';
part 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  NoteBloc() : super(NoteInitial()) {
    on<GenerateNoteEvent>((event, emit)async {
          emit (NoteLoadingState());
          print("Note Loading is Started");
        await  Future.delayed(const Duration(seconds: 3),() {
            emit(NoteLodedState(note: 'This is the note for you'));
          },
          );
    }
    );
  }
}
