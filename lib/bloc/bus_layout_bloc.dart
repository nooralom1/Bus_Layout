import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/bus_layout_repository.dart';
import 'bus_layout_event.dart';
import 'bus_layout_state.dart';

class BusLayoutBloc extends Bloc<BusLayoutEvent, BusLayoutState> {
  final BusLayoutRepository repository;

  BusLayoutBloc(this.repository) : super(BusLayoutInitial()) {
    on<FetchBusLayout>((event, emit) async {
      emit(BusLayoutLoading());
      try {
        final layout = await repository.fetchBusLayout(event.url);
        emit(BusLayoutLoaded(layout));
      } catch (e) {
        emit(BusLayoutError(e.toString()));
      }
    });
  }
}
