import 'package:coding_task/core/utils/colors.dart';
import 'package:flutter/material.dart';

class StackedAvatars extends StatelessWidget {
  final List<dynamic> avatars;
  final double size;
  final double overlap;
  final int maxVisible;
  final Color borderColor;
  final double borderWidth;

  const StackedAvatars({
    super.key,
    required this.avatars,
    this.size = 24,
    this.overlap = 12,
    this.maxVisible = 4,
    this.borderColor = AppColors.white,
    this.borderWidth = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    final visibleAvatars = avatars.take(maxVisible).toList();
    final stackWidth = visibleAvatars.length > 1
        ? (visibleAvatars.length - 1) * overlap + size
        : size;

    return SizedBox(
      width: stackWidth,
      height: size,
      child: Stack(
        children: List.generate(
          visibleAvatars.length,
          (i) => Positioned(
            left: i * overlap,
            child: Container(
              height: size,
              width: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: borderColor, width: borderWidth),
              ),
              child: ClipOval(
                child: visibleAvatars[i].image(fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
