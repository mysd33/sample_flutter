import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ja')];

  /// The title of the application
  ///
  /// In ja, this message translates to:
  /// **'Todo管理アプリ'**
  String get title;

  /// The title of the menu screen
  ///
  /// In ja, this message translates to:
  /// **'Todo管理アプリ メニュー'**
  String get menu_title;

  /// The title of the todo list screen
  ///
  /// In ja, this message translates to:
  /// **'Todoリスト'**
  String get todo_list_title;

  /// The label for adding a todo
  ///
  /// In ja, this message translates to:
  /// **'Todoを追加'**
  String get todo_add;

  /// The todo text field label
  ///
  /// In ja, this message translates to:
  /// **'やること'**
  String get todo_label;

  /// The label for creating a todo
  ///
  /// In ja, this message translates to:
  /// **'作成'**
  String get todo_create;

  /// The label for completing a todo
  ///
  /// In ja, this message translates to:
  /// **'完了'**
  String get todo_complete;

  /// The label for deleting a todo
  ///
  /// In ja, this message translates to:
  /// **'削除'**
  String get todo_delete;

  /// The error message when completing a todo fails
  ///
  /// In ja, this message translates to:
  /// **'Todoを完了できませんでした。'**
  String get todo_complete_error;

  /// The error message when deleting a todo fails
  ///
  /// In ja, this message translates to:
  /// **'Todoを削除できませんでした。'**
  String get todo_delete_error;

  /// The label for cancelling todo creation
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get todo_cancel;

  /// The error message when loading todos fails
  ///
  /// In ja, this message translates to:
  /// **'Todoリストを読み込めませんでした。'**
  String get todo_load_error;

  /// The error message when creating a todo fails
  ///
  /// In ja, this message translates to:
  /// **'Todoを作成できませんでした。'**
  String get todo_create_error;

  /// The label for retrying an operation
  ///
  /// In ja, this message translates to:
  /// **'再試行'**
  String get todo_retry;

  /// The user ID
  ///
  /// In ja, this message translates to:
  /// **'ユーザID'**
  String get userId;

  /// The password
  ///
  /// In ja, this message translates to:
  /// **'パスワード'**
  String get password;

  /// The label name of the login button
  ///
  /// In ja, this message translates to:
  /// **'ログイン'**
  String get login;

  /// Validation message for required fields
  ///
  /// In ja, this message translates to:
  /// **'{label}は必須です。'**
  String validation_required(String label);

  /// Authentication error message
  ///
  /// In ja, this message translates to:
  /// **'ユーザIDまたはパスワードが正しくありません。'**
  String get authentication_error;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
