import 'package:coding_task/core/extensions/context_extensions.dart';
import 'package:coding_task/core/extensions/widget_extensions.dart';
import 'package:coding_task/core/utils/colors.dart';
import 'package:coding_task/core/utils/enums.dart';
import 'package:coding_task/l10n/l10n.dart';
import 'package:coding_task/presentation/features/onboarding/data/repository/user_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageTile extends ConsumerStatefulWidget {
  const LanguageTile({super.key, required this.lang});

  final Language lang;

  @override
  ConsumerState<LanguageTile> createState() => _LanguageTileState();
}

class _LanguageTileState extends ConsumerState<LanguageTile> {
  @override
  Widget build(BuildContext context) {
    final selectedLang = ref.watch(currentUserLanguage);
    return GestureDetector(
      onTap: () => ref.read(userRepositoryProvider).updateLanguage(widget.lang),
      child:
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                langName(widget.lang),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.brandText,
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.brandText),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(6),
                child: Container(
                  decoration: BoxDecoration(
                    color: switch ((selectedLang == widget.lang)) {
                      true => AppColors.brandText,
                      _ => Colors.transparent,
                    },
                    shape: BoxShape.circle,
                  ),
                  height: 8,
                  width: 8,
                ),
              ),
            ],
          ).withContainer(
            padding: EdgeInsets.only(left: 8, right: 8, top: 12, bottom: 20),
            border: Border(bottom: BorderSide(color: AppColors.langBorder)),
          ),
    );
  }

  String langName(Language lang) {
    return switch (lang) {
      Language.french => context.l10n.french,
      Language.german => context.l10n.german,
      Language.spanish => context.l10n.spanish,
      _ => context.l10n.english,
    };
  }
}
