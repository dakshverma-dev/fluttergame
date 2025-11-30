import 'package:flutter/material.dart';
import 'dart:math';
import '../utils/constants.dart';

/// Signal interception loading screen
/// Shown while ads are loading to maintain narrative immersion
class SignalInterceptionScreen extends StatefulWidget {
  final VoidCallback? onComplete;
  final Duration? duration;

  const SignalInterceptionScreen({
    Key? key,
    this.onComplete,
    this.duration,
  }) : super(key: key);

  @override
  State<SignalInterceptionScreen> createState() => _SignalInterceptionScreenState();
}

class _SignalInterceptionScreenState extends State<SignalInterceptionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    )..repeat();

    // Auto-complete after duration
    if (widget.duration != null) {
      Future.delayed(widget.duration!, () {
        if (mounted) {
          widget.onComplete?.call();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.deepBlack,
      body: Stack(
        children: [
          // Animated static background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: StaticNoisePainter(
                  seed: _random.nextInt(1000),
                ),
                size: Size.infinite,
              );
            },
          ),
          
          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glitch text effect
                _buildGlitchText('INTERCEPTING SIGNAL'),
                
                const SizedBox(height: 40),
                
                // Signal strength bars
                _buildSignalBars(),
                
                const SizedBox(height: 20),
                
                // Status text
                Text(
                  'DECRYPTION IN PROGRESS...',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    color: AppConstants.textGray.withOpacity(0.6),
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlitchText(String text) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final glitchOffset = _random.nextBool() ? _random.nextDouble() * 4 - 2 : 0.0;
        
        return Stack(
          children: [
            // Red channel
            Transform.translate(
              offset: Offset(-glitchOffset, 0),
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: 'sans-serif',
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.withOpacity(0.5),
                  letterSpacing: 4,
                ),
              ),
            ),
            
            // Blue channel
            Transform.translate(
              offset: Offset(glitchOffset, 0),
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: 'sans-serif',
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.withOpacity(0.5),
                  letterSpacing: 4,
                ),
              ),
            ),
            
            // Main text
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'sans-serif',
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 4,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSignalBars() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final isActive = _random.nextDouble() > 0.3;
            return Container(
              width: 8,
              height: 20 + (index * 8.0),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isActive
                    ? AppConstants.neonCyan
                    : AppConstants.subtleGray,
                borderRadius: BorderRadius.circular(2),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: AppConstants.neonCyan.withOpacity(0.5),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
            );
          },
        );
      }),
    );
  }
}

/// Custom painter for static noise effect
class StaticNoisePainter extends CustomPainter {
  final int seed;
  final Random _random;

  StaticNoisePainter({required this.seed}) : _random = Random(seed);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    
    for (int i = 0; i < 500; i++) {
      final x = _random.nextDouble() * size.width;
      final y = _random.nextDouble() * size.height;
      final opacity = _random.nextDouble() * 0.3;
      
      paint.color = Colors.white.withOpacity(opacity);
      canvas.drawCircle(Offset(x, y), 1, paint);
    }
  }

  @override
  bool shouldRepaint(StaticNoisePainter oldDelegate) => true;
}
