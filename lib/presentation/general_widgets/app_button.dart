import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:flutter/material.dart';

class AppButton extends StatefulWidget {
  final String text;
  final double height;
  final double width;
  final double cornerRadius;
  final bool hasBorder;
  final Color backgroundColor;
  final Color borderColor;

  final VoidCallback onPressed;
  final String? leading;

  const AppButton({
    this.height = 48,
    this.width = double.infinity,
    this.hasBorder = false,
    this.cornerRadius = 20,
    required this.backgroundColor,
    this.borderColor = Colors.transparent,
    required this.text,
    required this.onPressed,
    this.leading,
    super.key,
  });

  @override
  State<AppButton> createState() => _AppButton();
}

class _AppButton extends State<AppButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: Container(
        alignment: Alignment.center,
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          border: Border.all(width: 1.0, color: widget.borderColor),

          borderRadius: BorderRadius.circular(widget.cornerRadius),
          color: widget.backgroundColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FittedBox(
              child: Row(
                children: [
                  if (widget.leading != null) ...[
                    AppSvgIcon(
                      path: widget.leading!,
                      fit: BoxFit.scaleDown,
                      color: AppColors.white,
                    ),
                    SizedBox(width: 12),
                  ],
                  Text(widget.text, style: context.textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
