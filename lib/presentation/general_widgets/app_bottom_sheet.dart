import 'package:coding_task/core/utils/colors.dart';
import 'package:flutter/material.dart';

/// [AppBottomSheet] is a bottomsheet widget built
/// with flutter widgets.
/// ### Params:
/// * [width] - Optional preferred width of the view
/// * [height] - Optional preferred height of the view
/// * [content] - required body for the sheet where all your custom views
/// goes in.
///
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    required this.content,
    super.key,

    this.height,
    this.width,

    this.cancelPadding,

    this.padding,
  });

  final Widget content;
  final double? height;
  final double? width;

  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? cancelPadding;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ColorFilter.mode(
        Colors.black.withValues(alpha: 0.2),
        BlendMode.srcOver,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * .8,
          minHeight: 100,
          minWidth: width ?? MediaQuery.of(context).size.width,
        ),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          color: AppColors.white,
        ),
        padding: padding ?? const EdgeInsets.all(20),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 16,),
                Center(
                  child: Container(
                    width: 52,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.brandBorder,
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: content,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
