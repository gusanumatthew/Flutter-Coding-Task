import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/extensions/navigation_extensions.dart';
import 'package:coding_task/core/extensions/widget_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/core/utils/enums.dart';
import 'package:coding_task/gen/assets.gen.dart';
import 'package:coding_task/l10n/l10n.dart';
import 'package:coding_task/presentation/features/onboarding/presentation/pages/widgets/language_tile.dart';
import 'package:coding_task/presentation/general_widgets/app_bottom_sheet.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:flutter/material.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBottomSheet(
      padding: EdgeInsets.zero,
      content: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.select,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.brandText,
                  fontWeight: FontWeight.w500,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              AppSvgIcon(path: Assets.svgs.x, onTap: () => context.pop()),
            ],
          ).withContainer(
            padding: EdgeInsets.only(left: 24, right: 24, bottom: 16),
            border: Border(bottom: BorderSide(color: AppColors.langBorder)),
          ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: List.generate(Language.values.length, (i) {
                final lang = Language.values[i];
                return LanguageTile(lang: lang);
              }),
            ),
          ),
        ],
      ),
    );
  }
}
