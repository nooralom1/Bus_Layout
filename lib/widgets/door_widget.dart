import 'package:flutter/material.dart';

class DoorWidget extends StatelessWidget {
  const DoorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(6),
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey[600],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.door_sliding_outlined,
          color: Colors.white, size: 28),
    );
  }
}
