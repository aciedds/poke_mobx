import 'package:flutter/material.dart';

class PokemonStatLinear extends StatelessWidget {
  
  final int value;

  
  final Color color;

  
  final Color backgroundColor;

  
  final double height;

  const PokemonStatLinear({
    super.key,
    required this.value,
    this.color = const Color(0xFFF17B8B),
    this.backgroundColor = const Color(0xFFEDEDED),
    this.height = 20,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (value.clamp(0, 100)) / 100.0;

    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: Container(
        height: height,
        width: double.infinity,
        color: backgroundColor,
        alignment: Alignment.centerLeft,
        child: AnimatedFractionallySizedBox(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          widthFactor: progress,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
        ),
      ),
    );
  }
}
