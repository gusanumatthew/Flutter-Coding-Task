import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/extensions/navigation_extensions.dart';
import 'package:coding_task/core/extensions/widget_extensions.dart';
import 'package:coding_task/core/router/router.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/gen/assets.gen.dart';
import 'package:coding_task/l10n/l10n.dart';
import 'package:coding_task/presentation/features/onboarding/data/repository/user_repository_impl.dart';
import 'package:coding_task/presentation/features/onboarding/presentation/pages/widgets/language_selector.dart';
import 'package:coding_task/presentation/general_widgets/app_button.dart';
import 'package:coding_task/presentation/general_widgets/app_svg_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Onboarding extends ConsumerStatefulWidget {
  const Onboarding({super.key});

  @override
  ConsumerState<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends ConsumerState<Onboarding> {
  @override
  Widget build(BuildContext context) {
    final selectedLang = ref.watch(currentUserLanguage);
    return Scaffold(
      body: Container(
        height: context.height,
        width: context.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Assets.images.onboarding.provider(),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet<void>(
                        isScrollControlled: true,
                        context: context,
                        builder: (context) {
                          return LanguageSelector();
                        },
                      );
                    },
                    child:
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${selectedLang.name} (${(selectedLang.locale.languageCode).toUpperCase()})',
                              style: context.textTheme.bodyMedium,
                            ),
                            SizedBox(width: 4),
                            AppSvgIcon(path: Assets.svgs.arrowDown),
                          ],
                        ).withContainer(
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 12,
                          ),
                          border: Border.all(color: AppColors.white),
                          borderRadius: BorderRadius.circular(20),
                        ),
                  ),
                ),
                const Spacer(),
                Text(
                  context.l10n.connect,
                  style: context.textTheme.titleSmall,
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 20),
                AppButton(
                  backgroundColor: AppColors.primaryColor,
                  leading: Assets.svgs.apple,
                  text: context.l10n.withApple,
                  onPressed: () => context.pushNamed(AppRouter.feeds),
                ),
                SizedBox(height: 8),
                AppButton(
                  backgroundColor: AppColors.secondaryColor,
                  leading: Assets.svgs.google,
                  text: context.l10n.withGoogle,
                  onPressed: () => context.pushNamed(AppRouter.feeds),
                ),
                SizedBox(height: 8),
                AppButton(
                  backgroundColor: Colors.transparent,
                  leading: Assets.svgs.mail,
                  text: context.l10n.withEmail,
                  borderColor: AppColors.white,
                  onPressed: () {},
                ),
                SizedBox(height: 16),
                Text(
                  context.l10n.bySignUp,
                  style: context.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
