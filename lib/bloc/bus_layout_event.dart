abstract class BusLayoutEvent {}

class FetchBusLayout extends BusLayoutEvent {
  final String url;
  FetchBusLayout(this.url);
}
