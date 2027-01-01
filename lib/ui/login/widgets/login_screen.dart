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

  final _formKey = GlobalKey<FormState>();
  final _userIdTextEditingController = TextEditingController();
  final _passwordTextEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // TODO: 画面の入力部品化、テーマの変更
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.title)
      ),
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              controller: _userIdTextEditingController,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.userId,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.validation_required(AppLocalizations.of(context)!.userId);
                }
                return null;
              },
            ),
            TextFormField(
              controller: _passwordTextEditingController,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.password,
              ),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.validation_required(AppLocalizations.of(context)!.password);
                }
                return null;
              },
            ),
            ElevatedButton(
              onPressed: () {
                final formState = _formKey.currentState!;
                if (!formState.validate()) {
                  return;
                }
                // TODO: Implement login logic
                _logger.d("ログインボタン押下: userId ${_userIdTextEditingController.text}, password ${_passwordTextEditingController.text}");
              },
              child: Text(AppLocalizations.of(context)!.login),
            ),
          ],
        ),
      ),
    );
  }
}
