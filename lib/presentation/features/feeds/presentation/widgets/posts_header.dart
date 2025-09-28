import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/extensions/navigation_extensions.dart';
import 'package:coding_task/core/extensions/widget_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/gen/assets.gen.dart' show Assets;
import 'package:coding_task/l10n/l10n.dart';
import 'package:coding_task/presentation/features/feeds/presentation/widgets/stacked_avatars.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:flutter/material.dart';

class PostsHeader extends StatelessWidget {
  const PostsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final members = [
      Assets.images.avatar1,
      Assets.images.avatar2,
      Assets.images.avatar3,
      Assets.images.avatar4,
      Assets.images.avatar5,
    ];
    return Stack(
      children: [
        Assets.images.postHeader.image(),
        Positioned(
          top: 10,
          right: 20,
          child: SafeArea(
            child: AppSvgIcon(
              path: Assets.svgs.moreVertical,
              onTap: () => context.pop(),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Ekwale People', style: context.textTheme.bodyLarge),
                    SizedBox(width: 4),
                    AppSvgIcon(path: Assets.svgs.verified),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(
                      height: 16,
                      width: 16,
                      child: Assets.images.flag.image(fit: BoxFit.cover),
                    ),
                    SizedBox(width: 8),
                    Text('Nigerian', style: context.textTheme.bodyMedium),
                    SizedBox(width: 8),
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        height: 3,
                        width: 3,
                        alignment: Alignment.center,
                      ),
                    ),
                    SizedBox(width: 8),
                    AppSvgIcon(path: Assets.svgs.users),
                    SizedBox(width: 8),
                    Text('Local', style: context.textTheme.bodyMedium),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        StackedAvatars(
                          avatars: members,
                          size: 24,
                          overlap: 12,
                          maxVisible: 4,
                        ),
                        SizedBox(width: 8),
                        Text(
                          '170 ${context.l10n.members}',
                          style: context.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: Row(
            spacing: 16,
            children: [
              AppSvgIcon(path: Assets.svgs.userRoundPlus),
              AppSvgIcon(path: Assets.svgs.info),
              AppSvgIcon(
                path: Assets.svgs.settings,
                fit: BoxFit.scaleDown,
              ).withContainer(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
                height: 32,
                width: 32,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
