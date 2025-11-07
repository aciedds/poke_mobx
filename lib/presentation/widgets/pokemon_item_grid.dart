import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class PokemonGridItem extends StatefulWidget {
  final String id;
  final String name;
  final String imageUrl;
  final Uint8List? imageBytes;
  final bool isSelected;
  final VoidCallback onTap;

  const PokemonGridItem({
    super.key,
    required this.id,
    required this.name,
    required this.imageUrl,
    this.isSelected = false,
    required this.onTap,
    this.imageBytes,
  });

  @override
  State<PokemonGridItem> createState() => _PokemonGridItemState();
}

class _PokemonGridItemState extends State<PokemonGridItem>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;
  late AnimationController _controller;

  final activeColor = const Color(0xFF56C596);

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 100),
          lowerBound: 0.0,
          upperBound: 0.05,
        )..addListener(() {
          setState(() {
            _scale = 1 - _controller.value;
          });
        });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: _scale,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: widget.isSelected
              ? Border.all(color: activeColor, width: 2)
              : null,
          boxShadow: widget.isSelected
              ? []
              : [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: widget.onTap,
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,
            splashColor: activeColor.withOpacity(0.15),
            highlightColor: Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.id,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Expanded(
                    child: widget.imageUrl.isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: widget.imageUrl,
                            fit: BoxFit.contain,
                            placeholder: (context, url) => const Center(
                              child: SizedBox(
                                height: 32,
                                width: 32,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) {
                              debugPrint("${widget.imageBytes}");
                              if (widget.imageBytes != null) {
                                return Image.memory(
                                  widget.imageBytes!,
                                  fit: BoxFit.contain,
                                );
                              }
                              return const Icon(Icons.error_outline, size: 40);
                            },
                          )
                        : (widget.imageBytes != null
                              ? Image.memory(
                                  widget.imageBytes!,
                                  fit: BoxFit.contain,
                                )
                              : const Icon(Icons.error_outline, size: 40)),
                  ),
                  const SizedBox(height: 8),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: widget.isSelected ? activeColor : Colors.black87,
                    ),
                    child: Text(widget.name),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
