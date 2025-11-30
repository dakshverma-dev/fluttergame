import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../utils/constants.dart';

/// Cinematic scene widget with Ken Burns effect
/// Creates a "breathing" image with slow zoom and pan
class CinematicScene extends StatefulWidget {
  final String imageUrl;
  final bool isAsset;
  final Duration? duration;
  final double? minZoom;
  final double? maxZoom;
  final bool showFilmGrain;

  const CinematicScene({
    Key? key,
    required this.imageUrl,
    this.isAsset = true,
    this.duration,
    this.minZoom,
    this.maxZoom,
    this.showFilmGrain = true,
  }) : super(key: key);

  @override
  State<CinematicScene> createState() => _CinematicSceneState();
}

class _CinematicSceneState extends State<CinematicScene>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _zoomAnimation;
  late Animation<Offset> _panAnimation;

  // Random pan direction for variety
  late double _panX;
  late double _panY;

  @override
  void initState() {
    super.initState();
    
    // Generate random pan direction
    final random = math.Random();
    _panX = (random.nextDouble() - 0.5) * 0.1; // -0.05 to 0.05
    _panY = (random.nextDouble() - 0.5) * 0.1;

    // Initialize animation controller
    _controller = AnimationController(
      duration: widget.duration ?? AppConstants.cinematicZoomDuration,
      vsync: this,
    );

    // Zoom animation (1.0 to 1.15)
    _zoomAnimation = Tween<double>(
      begin: widget.minZoom ?? AppConstants.cinematicZoomMin,
      end: widget.maxZoom ?? AppConstants.cinematicZoomMax,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // Pan animation
    _panAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(_panX, _panY),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // Start animation and loop
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Animated image with Ken Burns effect
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..translate(
                  _panAnimation.value.dx * 100,
                  _panAnimation.value.dy * 100,
                )
                ..scale(_zoomAnimation.value),
              child: child,
            );
          },
          child: widget.isAsset
              ? Image.asset(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return _buildPlaceholder();
                  },
                )
              : Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return _buildPlaceholder();
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return _buildPlaceholder();
                  },
                ),
        ),
        
        // Film grain overlay
        if (widget.showFilmGrain) _buildFilmGrain(),
      ],
    );
  }

  Widget _buildFilmGrain() {
    return Opacity(
      opacity: AppConstants.filmGrainOpacity,
      child: Image.asset(
        'assets/textures/film_grain.png',
        fit: BoxFit.cover,
        repeat: ImageRepeat.repeat,
        errorBuilder: (context, error, stackTrace) {
          // Fallback: use a simple noise pattern
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.05),
                  Colors.black.withOpacity(0.05),
                  Colors.white.withOpacity(0.05),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppConstants.richBlack,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_not_supported,
              size: 64,
              color: AppConstants.textGray.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'IMAGE UNAVAILABLE',
              style: TextStyle(
                fontFamily: 'sans-serif',
                color: AppConstants.textGray.withOpacity(0.5),
                fontSize: 12,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
