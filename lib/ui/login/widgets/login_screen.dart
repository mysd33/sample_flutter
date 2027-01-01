import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sample_flutter/ui/core/l10n/app_localizations.dart';
import 'package:sample_flutter/ui/login/view_models/login_viewmodel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // TODO: ロガーの位置を検討
  final _logger = Logger(
    printer: PrettyPrinter(),
  );


  @override
  Widget build(BuildContext context) {
    // TODO: 画面実装
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.title)
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.userId,
              ),
            ),
            TextField(
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.password,
              ),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement login logic
                _logger.d("ログインボタン押下");
              },
              child: Text(AppLocalizations.of(context)!.login),
            ),
          ],
        ),
      ),
    );
  }
}
