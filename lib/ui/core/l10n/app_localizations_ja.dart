// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get title => 'Todo管理アプリ';

  @override
  String get menu_title => 'Todo管理アプリ メニュー';

  @override
  String get userId => 'ユーザID';

  @override
  String get password => 'パスワード';

  @override
  String get login => 'ログイン';

  @override
  String validation_required(String label) {
    return '$labelは必須です。';
  }

  @override
  String get authentication_error => 'ユーザIDまたはパスワードが正しくありません。';
}
