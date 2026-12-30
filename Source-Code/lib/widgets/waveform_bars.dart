import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Smooth animated equalizer bars used during listening and recording states.
class WaveformBars extends StatefulWidget {
  const WaveformBars({
    super.key,
    required this.active,
    this.color = const Color(0xFF4F46E5),
    this.barCount = 18,
    this.height = 38,
  });

  final bool active;
  final Color color;
  final int barCount;
  final double height;

  @override
  State<WaveformBars> createState() => _WaveformBarsState();
}

class _WaveformBarsState extends State<WaveformBars>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
    if (widget.active) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant WaveformBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.active && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value * math.pi * 2;
        return SizedBox(
          height: widget.height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(widget.barCount, (index) {
              final wave = widget.active
                  ? (0.3 +
                      0.7 *
                          ((math.sin(t + index * 0.55) + 1) / 2) *
                          (0.65 + 0.35 * math.cos(t * 0.7 - index * 0.35)))
                  : (0.18 + 0.22 * math.sin(index * 0.9).abs());
              final barHeight =
                  (widget.height * wave).clamp(5.0, widget.height);
              return Container(
                width: 4,
                height: barHeight,
                margin: const EdgeInsets.symmetric(horizontal: 2.2),
                decoration: BoxDecoration(
                  color: widget.color.withValues(
                    alpha: widget.active ? 0.92 : 0.32,
                  ),
                  borderRadius: BorderRadius.circular(99),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
