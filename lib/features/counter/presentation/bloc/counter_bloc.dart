import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_counter.dart';
import '../../domain/usecases/increment_counter.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  final GetCounter getCounter;
  final IncrementCounter incrementCounter;

  CounterBloc({
    required this.getCounter,
    required this.incrementCounter,
  }) : super(CounterInitial()) {
    on<GetCounterEvent>((event, emit) async {
      emit(CounterLoading());
      final failureOrCounter = await getCounter(NoParams());
      failureOrCounter.fold(
        (failure) => emit(const CounterError(message: 'Failed to load counter')),
        (counter) => emit(CounterLoaded(value: counter.value)),
      );
    });

    on<IncrementCounterEvent>((event, emit) async {
      final failureOrCounter = await incrementCounter(NoParams());
      failureOrCounter.fold(
        (failure) => emit(const CounterError(message: 'Failed to increment counter')),
        (counter) => emit(CounterLoaded(value: counter.value)),
      );
    });
  }
}
