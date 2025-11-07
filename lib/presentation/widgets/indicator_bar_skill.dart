import 'package:flutter/material.dart';

class IndicatorBarSkill extends StatelessWidget {
  final double value;
  const IndicatorBarSkill({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      backgroundColor: Colors.grey,
      valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
      minHeight: 10,
      value: value,
    );
  }
}
