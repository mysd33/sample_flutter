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
  String get todo_list_title => 'Todoリスト';

  @override
  String get todo_add => 'Todoを追加';

  @override
  String get todo_label => 'やること';

  @override
  String get todo_create => '作成';

  @override
  String get todo_complete => '完了';

  @override
  String get todo_delete => '削除';

  @override
  String get todo_complete_error => 'Todoを完了できませんでした。';

  @override
  String get todo_delete_error => 'Todoを削除できませんでした。';

  @override
  String get todo_cancel => 'キャンセル';

  @override
  String get todo_load_error => 'Todoリストを読み込めませんでした。';

  @override
  String get todo_create_error => 'Todoを作成できませんでした。';

  @override
  String get todo_retry => '再試行';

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
