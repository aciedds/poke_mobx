import 'dart:ui';

import 'package:flutter/material.dart';
import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:poke_mobx/presentation/navigations/navigation_path.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _splitAnimation;
  late Animation<double> _fadeAnimation;
  bool _showSplit = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _splitAnimation = Tween<double>(
      begin: 0.0,
      end: 80.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _showSplit = true);
        _controller.forward();
      }
    });

    Timer(const Duration(seconds: 5), () {
      if (mounted) {
        context.replace(NavigationPath.generations);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1B3A5F), Color(0xFF2C5F8D), Color(0xFF1B3A5F)],
          ),
        ),
        child: Stack(
          children: [
            Image.asset(
              "assets/home-bg.jpg",
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),

            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(color: Colors.black.withOpacity(0.85)),
              ),
            ),

            Column(
              children: [
                Expanded(
                  child: Center(
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (!_showSplit)
                              Image.asset(
                                'assets/pokeball-logo.png',
                                width: 120,
                                height: 120,
                              )
                            else
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Transform.translate(
                                    offset: Offset(
                                      0,
                                      -_splitAnimation.value / 8,
                                    ),
                                    child: FadeTransition(
                                      opacity: _fadeAnimation,
                                      child: Image.asset(
                                        'assets/pokeball-logo.png',
                                        width: 120,
                                        height: 120,
                                      ),
                                    ),
                                  ),

                                  Transform.translate(
                                    offset: Offset(
                                      0,
                                      _splitAnimation.value / 8,
                                    ),
                                    child: FadeTransition(
                                      opacity: _fadeAnimation,
                                      child: Image.asset(
                                        'assets/pokemon-logo.png',
                                        width: 250,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
