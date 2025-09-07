class BusItem {
  final String type;
  final String? name;

  BusItem({required this.type, this.name});

  factory BusItem.fromJson(Map<String, dynamic> json) {
    return BusItem(
      type: json['type'],
      name: json['name'],
    );
  }
}
