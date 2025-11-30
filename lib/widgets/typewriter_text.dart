import 'package:flutter/material.dart';
import 'dart:async';
import '../utils/constants.dart';

/// Typewriter text effect widget
/// Reveals text character by character, synchronized with audio narration
class TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration? charDelay;
  final VoidCallback? onComplete;
  final bool autoStart;

  const TypewriterText({
    Key? key,
    required this.text,
    this.style,
    this.charDelay,
    this.onComplete,
    this.autoStart = true,
  }) : super(key: key);

  @override
  State<TypewriterText> createState() => TypewriterTextState();
}

class TypewriterTextState extends State<TypewriterText> {
  String _displayedText = '';
  Timer? _timer;
  int _currentIndex = 0;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    if (widget.autoStart) {
      start();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Start the typewriter effect
  void start() {
    _timer?.cancel();
    _currentIndex = 0;
    _displayedText = '';
    _isComplete = false;

    _timer = Timer.periodic(
      widget.charDelay ?? AppConstants.typewriterCharDelay,
      (timer) {
        if (_currentIndex < widget.text.length) {
          setState(() {
            _displayedText += widget.text[_currentIndex];
            _currentIndex++;
          });
        } else {
          timer.cancel();
          _isComplete = true;
          widget.onComplete?.call();
        }
      },
    );
  }

  /// Pause the typewriter effect
  void pause() {
    _timer?.cancel();
  }

  /// Resume the typewriter effect
  void resume() {
    if (!_isComplete && _currentIndex < widget.text.length) {
      _timer = Timer.periodic(
        widget.charDelay ?? AppConstants.typewriterCharDelay,
        (timer) {
          if (_currentIndex < widget.text.length) {
            setState(() {
              _displayedText += widget.text[_currentIndex];
              _currentIndex++;
            });
          } else {
            timer.cancel();
            _isComplete = true;
            widget.onComplete?.call();
          }
        },
      );
    }
  }

  /// Skip to the end
  void skip() {
    _timer?.cancel();
    setState(() {
      _displayedText = widget.text;
      _currentIndex = widget.text.length;
      _isComplete = true;
    });
    widget.onComplete?.call();
  }

  @override
  Widget build(BuildContext context) {
    final defaultStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontFamily: 'monospace',
          color: AppConstants.textGray,
          height: 1.6,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _displayedText,
          style: widget.style ?? defaultStyle,
        ),
        
        // Blinking cursor
        if (!_isComplete)
          AnimatedOpacity(
            opacity: _currentIndex % 2 == 0 ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: Text(
              '█',
              style: (widget.style ?? defaultStyle)?.copyWith(
                color: AppConstants.neonCyan,
              ),
            ),
          ),
      ],
    );
  }
}
