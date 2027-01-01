import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sample_flutter/routing/routes.dart';
import 'package:sample_flutter/ui/core/l10n/app_localizations.dart';
import 'package:sample_flutter/ui/login/view_models/login_viewmodel.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdTextEditingController = TextEditingController();
  final _passwordTextEditingController = TextEditingController();
  final _logger = Logger();
  String? _errorMessage;

  @override
  void dispose() {
    _userIdTextEditingController.dispose();
    _passwordTextEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginViewModelProvider);

    ref.listen(loginViewModelProvider, ((previous, next) {
      // ログイン成功時にメニュー画面へ遷移
      if (previous?.isLoading == true && next.hasValue) {
        // TODO: ログインエラーのハンドリング見直し
        if (next.value != null) {
          context.push(Routes.menu);
        } else {
          _logger.w('ログインエラー');
          setState(() {
            _errorMessage = AppLocalizations.of(context)!.authentication_error;
          });
        }
      }
    }));

    // TODO: 画面の入力部品化、テーマの変更
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.title)),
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
                  return AppLocalizations.of(
                    context,
                  )!.validation_required(AppLocalizations.of(context)!.userId);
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
                  return AppLocalizations.of(context)!.validation_required(
                    AppLocalizations.of(context)!.password,
                  );
                }
                return null;
              },
            ),
            SizedBox(
              height: 24,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _errorMessage ?? '',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: loginState.isLoading
                  ? null
                  : () {
                      final formState = _formKey.currentState!;
                      if (!formState.validate()) {
                        return;
                      }
                      setState(() {
                        _errorMessage = null;
                      });
                      ref
                          .read(loginViewModelProvider.notifier)
                          .login(
                            userId: _userIdTextEditingController.text,
                            password: _passwordTextEditingController.text,
                          );
                    },
              child: loginState.isLoading
                  ? CircularProgressIndicator()
                  : Text(AppLocalizations.of(context)!.login),
            ),
          ],
        ),
      ),
    );
  }
}
