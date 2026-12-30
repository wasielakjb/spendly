import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/theme/app_colors.dart';
import 'package:spendly/app/theme/app_text_theme.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    typography: Typography.material2021(),
    textTheme: lightTextTheme,
    colorScheme: lightColorScheme,
    bottomSheetTheme: BottomSheetThemeData(
      showDragHandle: true,
      dragHandleColor: lightColorScheme.outline,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightColorScheme.surfaceContainer,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.surfaceContainer),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.surfaceContainer),
      ),
      hintStyle: lightTextTheme.bodyLarge?.copyWith(
        color: lightColorScheme.outline,
        overflow: TextOverflow.ellipsis,
      ),
      prefixIconColor: lightColorScheme.outlineVariant,
      suffixIconColor: lightColorScheme.outlineVariant,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
    ),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    typography: Typography.material2021(),
    textTheme: darkTextTheme,
    colorScheme: darkColorScheme,
    bottomSheetTheme: BottomSheetThemeData(
      showDragHandle: true,
      dragHandleColor: darkColorScheme.outline,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkColorScheme.surfaceContainer,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: darkColorScheme.surfaceContainer),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: darkColorScheme.surfaceContainer),
      ),
      hintStyle: darkTextTheme.bodyLarge?.copyWith(
        color: darkColorScheme.outline,
        overflow: TextOverflow.ellipsis,
      ),
      prefixIconColor: darkColorScheme.outlineVariant,
      suffixIconColor: darkColorScheme.outlineVariant,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
    ),
  );
}
