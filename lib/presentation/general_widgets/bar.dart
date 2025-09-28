import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/gen/assets.gen.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:flutter/material.dart';

class Bar extends StatelessWidget {
  final bool isSelected;
  final String text;
  final VoidCallback? onTap;
  final Color color;
  final EdgeInsetsGeometry? padding;

  const Bar({
    super.key,
    required this.isSelected,
    required this.text,
    this.onTap,
    this.color = AppColors.brandText,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Opacity(
            opacity: isSelected ? 1.0 : 0.5,
            child: Text(
              text,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,

                color: isSelected ? color : color.withValues(alpha: 0.7),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isSelected) ...[
            SizedBox(width: 4),
            AppSvgIcon(path: Assets.svgs.arrowDown, color: AppColors.brandText),
          ],
        ],
      ),
    );
  }
}

class PostBarType extends StatefulWidget {
  final void Function(int)? onChanged;
  final int index;
  final String label1;
  final String label2;
  final String label3;

  const PostBarType({
    super.key,
    this.onChanged,
    this.index = 0,
    required this.label1,
    required this.label2,
    required this.label3,
  });
  @override
  State<PostBarType> createState() => _PostBarTypeState();
}

class _PostBarTypeState extends State<PostBarType> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 15),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.langBorder, width: 3),
        ),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
       
        children: [
          Bar(isSelected: widget.index == 0, text: widget.label1, onTap: () {}),
          Bar(isSelected: widget.index == 1, text: widget.label2, onTap: () {}),

          Bar(isSelected: widget.index == 2, text: widget.label3, onTap: () {}),
        ],
      ),
    );
  }
}
