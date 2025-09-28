import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/extensions/widget_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/gen/assets.gen.dart';
import 'package:coding_task/l10n/l10n.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:flutter/material.dart';

class PostsBody extends StatelessWidget {
  const PostsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  height: 40,
                  child: Assets.images.user.image(fit: BoxFit.cover),
                ),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Row(
                          children: [
                            Text(
                              'Anthony',
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: AppColors.brandText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 4),
                            AppSvgIcon(
                              path: Assets.svgs.verified,
                              fit: BoxFit.scaleDown,
                              height: 12,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Admin',
                              style: context.textTheme.bodySmall?.copyWith(
                                fontSize: 8,
                                color: AppColors.brandText,
                              ),
                            ).withContainer(
                              borderRadius: BorderRadius.circular(16),
                              padding: EdgeInsets.all(4),
                              color: AppColors.primaryColor.withValues(
                                alpha: 0.1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      'Just now',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: AppColors.brandText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            RotatedBox(
              quarterTurns: 3,
              child: AppSvgIcon(
                path: Assets.svgs.moreVertical,
                color: AppColors.brandText,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Text(
          context.l10n.congrats,
          style: context.textTheme.bodySmall?.copyWith(
            color: AppColors.brandText,
          ),
        ),
        SizedBox(height: 12),
        Assets.images.postImage.image(),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                AppSvgIcon(path: Assets.svgs.heart),
                SizedBox(width: 8),
                Text(
                  context.l10n.like,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppColors.brandText,
                    fontSize: 12,
                  ),
                ),

                SizedBox(width: 24),

                AppSvgIcon(path: Assets.svgs.messageSquare),
                SizedBox(width: 8),
                Text(
                  context.l10n.comment,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppColors.brandText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            Row(
              children: [
                AppSvgIcon(path: Assets.svgs.send),
                SizedBox(width: 8),
                Text(
                  context.l10n.share,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppColors.brandText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ).withContainer(
      padding: EdgeInsets.all(16),
      border: Border(bottom: BorderSide(color: AppColors.brandBorder)),
    );
  }
}
