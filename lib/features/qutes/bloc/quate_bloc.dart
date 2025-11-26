import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'quate_event.dart';
part 'quate_state.dart';

class QuateBloc extends Bloc<QuateEvent, QuateState> {
  QuateBloc() : super(QuateInitial()) {
    on<QuateRequestEvent>((event, emit)async {
        emit(QuateLoadingState());
        print("quate loadig started");
      await  Future.delayed(const Duration(seconds: 3),() {
          emit (QuateLodedState(quote: 'your quate is loded'));
        },);
    });
  }
}
