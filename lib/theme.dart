import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// The [AppTheme] defines light and dark themes for the app.
///
/// Theme setup for FlexColorScheme package v8.
/// Use same major flex_color_scheme package version. If you use a
/// lower minor version, some properties may not be supported.
/// In that case, remove them after copying this theme to your
/// app or upgrade the package to version 8.3.1.
///
/// Use it in a [MaterialApp] like this:
///
/// MaterialApp(
///   theme: AppTheme.light,
///   darkTheme: AppTheme.dark,
/// );
abstract final class AppTheme {
  // Create an improved TextTheme for better legibility and rhythm.
  static TextTheme _improvedTextTheme(TextTheme base) => base.copyWith(
    displayLarge: base.displayLarge?.copyWith(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      height: 1.25,
    ),
    displayMedium: base.displayMedium?.copyWith(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    displaySmall: base.displaySmall?.copyWith(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      height: 1.35,
    ),
    headlineLarge: base.headlineLarge?.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    headlineMedium: base.headlineMedium?.copyWith(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    headlineSmall: base.headlineSmall?.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.25,
    ),
    titleLarge: base.titleLarge?.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.3,
    ),
    titleMedium: base.titleMedium?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      height: 1.25,
    ),
    titleSmall: base.titleSmall?.copyWith(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),
    bodyLarge: base.bodyLarge?.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    bodyMedium: base.bodyMedium?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),
    bodySmall: base.bodySmall?.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.3,
    ),
    labelLarge: base.labelLarge?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),
    labelSmall: base.labelSmall?.copyWith(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      height: 1.1,
    ),
  );

  // The FlexColorScheme defined light mode ThemeData.
  static ThemeData light = (() {
    final ThemeData t = FlexThemeData.light(
      // Using FlexColorScheme built-in FlexScheme enum based colors
      scheme: FlexScheme.shadGreen,
      // Component theme configurations for light mode.
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        tintedDisabledControls: true,
        useM2StyleDividerInM3: true,
        inputDecoratorIsFilled: true,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        alignedDropdown: true,
        navigationRailUseIndicator: true,
      ),
      // Direct ThemeData properties.
      visualDensity: FlexColorScheme.comfortablePlatformDensity,
      cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
    );

    // Apply improved (bolder) typography while keeping the rest of the theme
    // from FlexThemeData. Also update primaryTextTheme so AppBar/title
    // text gets the same treatment.
    return t.copyWith(
      textTheme: _improvedTextTheme(t.textTheme),
      primaryTextTheme: _improvedTextTheme(t.primaryTextTheme),
    );
  })();

  // The FlexColorScheme defined dark mode ThemeData.
  static ThemeData dark = (() {
    final ThemeData t = FlexThemeData.dark(
      // Using FlexColorScheme built-in FlexScheme enum based colors.
      scheme: FlexScheme.shadGreen,
      // Component theme configurations for dark mode.
      subThemesData: const FlexSubThemesData(
        interactionEffects: true,
        tintedDisabledControls: true,
        blendOnColors: true,
        useM2StyleDividerInM3: true,
        inputDecoratorIsFilled: true,
        inputDecoratorBorderType: FlexInputBorderType.outline,
        alignedDropdown: true,
        navigationRailUseIndicator: true,
      ),
      // Direct ThemeData properties.
      visualDensity: FlexColorScheme.comfortablePlatformDensity,
      cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
    );

    // Apply improved (bolder) typography for dark theme
    return t.copyWith(
      textTheme: _improvedTextTheme(t.textTheme),
      primaryTextTheme: _improvedTextTheme(t.primaryTextTheme),
    );
  })();
}
