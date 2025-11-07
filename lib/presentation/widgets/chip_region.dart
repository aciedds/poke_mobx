import 'package:flutter/material.dart';

class ChipRegion extends StatelessWidget {
  final String region;
  const ChipRegion({super.key, required this.region});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Row(
        children: [
          const Icon(Icons.location_on, size: 16),
          const SizedBox(width: 4),
          const Text("Region", style: TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          const Text(":", style: TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text(region),
        ],
      ),
    );
  }
}
