import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sample_flutter/routing/routes.dart';
import 'package:sample_flutter/ui/core/l10n/app_localizations.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.menu_title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => context.push(Routes.todo),
              child: Text(AppLocalizations.of(context)!.todo_list_title),
            ),
            ElevatedButton(
              onPressed: () {
                context.pop();
              },
              child: Text('戻る'),
            ),
          ],
        ),
      ),
    );
  }
}
