import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counterbloc_event.dart';
part 'counterbloc_state.dart';

class CounterblocBloc extends Bloc<CounterblocEvent, CounterblocState> {
  CounterblocBloc() : super(CounterState(0)) {
    on<CounterIncrementEvent>((event, emit) {
      final currentValue = (state as CounterState).counterValue;
      emit(CounterState(currentValue + 1));
    });

    on<CounterDecrementEvent>((event, emit) {
      final currentValue = (state as CounterState).counterValue;
      emit(CounterState(currentValue - 1));
    }
    );
  }
}
