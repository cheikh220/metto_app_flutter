import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedProgressGauge extends StatelessWidget {
  final double progress;
  final double size;
  final Color color;

  const AnimatedProgressGauge({
    super.key,
    required this.progress,
    this.size = 200,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 10,
            backgroundColor: Colors.grey.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        Text(
          "${(progress * 100).toInt()}%",
          style: TextStyle(
            fontSize: size * 0.15,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ).animate(onPlay: (controller) => controller.repeat()).scale(
          begin: const Offset(1, 1),
          end:  const Offset(1.1, 1.1),
          duration: 500.ms,
        ),
      ],
    );
  }
}