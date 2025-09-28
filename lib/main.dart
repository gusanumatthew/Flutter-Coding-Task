import 'package:coding_task/core/router/router.dart';
import 'package:coding_task/core/utils/themes.dart';
import 'package:coding_task/data/local_storage/storage_keys.dart';
import 'package:coding_task/l10n/arb/app_localizations.dart';
import 'package:coding_task/presentation/features/onboarding/data/repository/user_repository_impl.dart';
import 'package:coding_task/presentation/features/onboarding/presentation/pages/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(HiveKeys.appBox);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final selectedLang = ref.watch(currentUserLanguage);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: MaterialApp(
          title: 'Coding Task',
          theme: AppTheme.lightTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: selectedLang.locale,
          home: Onboarding(),
          routes: AppRouter.routes,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
