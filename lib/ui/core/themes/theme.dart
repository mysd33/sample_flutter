import 'package:material_ui/material_ui.dart';

import 'colors.dart';

/// アプリケーションのテーマ
abstract final class AppTheme {
  // TODO: 見直し

  static const _textTheme = TextTheme(
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
    headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
    titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
    bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.grey3,
    ),
    labelSmall: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w500,
      color: AppColors.grey3,
    ),
    labelLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: AppColors.grey3,
    ),
  );

  static const _inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
    borderSide: BorderSide(color: AppColors.grey3, width: 1.5),
  );

  static const _inputDecorationTheme = InputDecorationTheme(
    border: _inputBorder,
    //enabledBorder: _inputBorder,
    //focusedBorder: _inputBorder,
    hintStyle: TextStyle(
      color: AppColors.grey3,
      fontSize: 18.0,
      fontWeight: FontWeight.w400,
    ),
  );

  static final _elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.blue1,
      foregroundColor: AppColors.lightColorScheme.onPrimary,
      minimumSize: const Size(0, 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static final _appBarTheme = AppBarTheme(
    backgroundColor: AppColors.grey2,
    foregroundColor: AppColors.lightColorScheme.onPrimary,
  );

  static final _floatingActionButtonTheme = FloatingActionButtonThemeData(
    backgroundColor: AppColors.blue2,
    foregroundColor: AppColors.lightColorScheme.onPrimary,
  );

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: AppColors.lightColorScheme,
    textTheme: _textTheme,
    inputDecorationTheme: _inputDecorationTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
    appBarTheme: _appBarTheme,
    floatingActionButtonTheme: _floatingActionButtonTheme,
    extensions: const [
      AppSpacing(
        pageMargin: EdgeInsets.only(left: 30, top: 100, right: 30, bottom: 50),
      ),
    ],
  );
}

/// マージンの統一
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({required this.pageMargin});

  final EdgeInsets pageMargin;

  @override
  AppSpacing copyWith({EdgeInsets? pageMargin}) {
    return AppSpacing(pageMargin: pageMargin ?? this.pageMargin);
  }

  @override
  AppSpacing lerp(covariant AppSpacing? other, double t) {
    if (other == null) return this;
    return AppSpacing(
      pageMargin: EdgeInsets.lerp(pageMargin, other.pageMargin, t)!,
    );
  }
}
