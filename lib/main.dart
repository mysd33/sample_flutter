import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sample_flutter/config/dependencies.dart';
import 'package:sample_flutter/data/repositories/user/user_repository_stub.dart';
import 'package:sample_flutter/routing/router.dart';
import 'package:sample_flutter/ui/core/l10n/app_localizations.dart';
import 'package:sample_flutter/ui/core/themes/theme.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        // TODO: 開発時のみスタブに差し替えするように定義を切り出す
        if (kDebugMode) ...[
          userRepositoryProvider.overrideWith(
            (ref) => StubUserRepository(ref.watch(localDataServiceProvider)),
          ),
        ],
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router(),
      onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context)!.title,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      // Flutter 3.50.0、3.50.1の場合は、以下の記載で回避要
      // https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui#apps-that-use-gen-l10n
      //localizationsDelegates: const [
      //  AppLocalizations.delegate,
      //  ...GlobalMaterialLocalizations.delegates,
      //],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
    );
  }
}
