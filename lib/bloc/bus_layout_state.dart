abstract class BusLayoutState {}

class BusLayoutInitial extends BusLayoutState {}

class BusLayoutLoading extends BusLayoutState {}

class BusLayoutLoaded extends BusLayoutState {
  final List<dynamic> layout;
  BusLayoutLoaded(this.layout);
}

class BusLayoutError extends BusLayoutState {
  final String message;
  BusLayoutError(this.message);
}
