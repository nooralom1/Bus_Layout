// ignore_for_file: unused_import

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bus_item.dart';

class BusLayoutRepository {
  Future<List<dynamic>> fetchBusLayout(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['record']['data'];
    } else {
      throw Exception("Failed to load bus layout");
    }
  }
}
