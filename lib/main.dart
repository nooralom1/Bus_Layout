import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/bus_layout_bloc.dart';
import 'bloc/bus_layout_event.dart';
import 'bloc/bus_layout_state.dart';
import 'repositories/bus_layout_repository.dart';
import 'widgets/door_widget.dart';
import 'widgets/driver_widget.dart';
import 'widgets/seat_widget.dart';
import 'widgets/space_widget.dart';

void main() {
  runApp(const BusApp());
}

class BusApp extends StatelessWidget {
  const BusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bus Layout',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider(
        create: (context) => BusLayoutBloc(BusLayoutRepository()),
        child: const BusLayoutScreen(),
      ),
    );
  }
}

class BusLayoutScreen extends StatefulWidget {
  const BusLayoutScreen({super.key});

  @override
  State<BusLayoutScreen> createState() => _BusLayoutScreenState();
}

class _BusLayoutScreenState extends State<BusLayoutScreen> {
  final api1 = "https://api.jsonbin.io/v3/b/68b7cce7d0ea881f407010d6";
  final api2 = "https://api.jsonbin.io/v3/b/68bd5016ae596e708fe58eb1";

  String currentApi = "";

  @override
  void initState() {
    super.initState();
    currentApi = api1;
    context.read<BusLayoutBloc>().add(FetchBusLayout(currentApi));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: currentApi == api1
            ? const Text("Bus Layout Api-1")
            : const Text("Bus Layout Api-2"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_horiz),
            onPressed: () {
              setState(() {
                currentApi = (currentApi == api1) ? api2 : api1;
              });
              context.read<BusLayoutBloc>().add(FetchBusLayout(currentApi));
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: BlocBuilder<BusLayoutBloc, BusLayoutState>(
          builder: (context, state) {
            if (state is BusLayoutLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is BusLayoutLoaded) {
              return _buildLayout(state.layout);
            } else if (state is BusLayoutError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildLayout(List<dynamic> layout) {
    // Find max number of columns
    int maxCols = 0;
    for (var row in layout) {
      if (row is List) {
        maxCols = row.length > maxCols ? row.length : maxCols;
      } else if (row is Map) {
        int maxKey =
            row.keys.map((e) => int.parse(e)).reduce((a, b) => a > b ? a : b);
        maxCols = (maxKey + 1) > maxCols ? (maxKey + 1) : maxCols;
      }
    }

    return SingleChildScrollView(
      child: Column(
        children: layout.map((row) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(maxCols, (index) {
              dynamic cell;
              if (row is List) {
                cell = index < row.length ? row[index] : {"type": "space"};
              } else if (row is Map) {
                cell = row.containsKey(index.toString())
                    ? row[index.toString()]
                    : {"type": "space"};
              }
              return _buildCell(cell);
            }),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCell(dynamic cell) {
    switch (cell['type']) {
      case 'seat':
        return SeatWidget(name: cell['name'] ?? "");
      case 'driver':
        return const DriverWidget();
      case 'door':
        return const DoorWidget();
      case 'space':
      default:
        return const SpaceWidget();
    }
  }
}
