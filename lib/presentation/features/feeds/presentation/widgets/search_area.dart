import 'package:coding_task/core/extensions/widget_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/gen/assets.gen.dart';
import 'package:coding_task/l10n/l10n.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:coding_task/presentation/general_widgets/app_textfield.dart';
import 'package:flutter/material.dart';

class SearchArea extends StatelessWidget {
  const SearchArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 40,
          child: Assets.images.user.image(fit: BoxFit.cover),
        ),
        SizedBox(width: 8),
        Expanded(
          child: AppFormField(
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: AppSvgIcon(path: Assets.svgs.photo, fit: BoxFit.scaleDown)
                  .withContainer(
                    shape: BoxShape.circle,
                    height: 25,
                    width: 25,

                    border: Border.all(
                      color: AppColors.brandBorder,
                      width: 1.06,
                    ),
                  ),
            ),

            hintText: context.l10n.write,
          ),
        ),
        SizedBox(width: 8),
        AppSvgIcon(
          path: Assets.svgs.send,
          fit: BoxFit.scaleDown,
          color: AppColors.white,
        ).withContainer(
          shape: BoxShape.circle,
          height: 40,
          width: 40,
          color: AppColors.brandBorder,
        ),
      ],
    ).withContainer(
      padding: EdgeInsets.all(16),
      border: Border(bottom: BorderSide(color: AppColors.brandBorder)),
    );
  }
}
