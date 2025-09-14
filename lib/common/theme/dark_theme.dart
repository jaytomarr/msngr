import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/utils/colors.dart';

ThemeData darkTheme() {
  final ThemeData base = ThemeData.dark(useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.dark(
      primary: primaryBlueDark,
      onPrimary: Colors.white,
      secondary: primaryBlueDark,
      onSecondary: Colors.white,
      tertiary: primaryBlueDark,
      onTertiary: Colors.white,
      surface: surfaceDark,
      onSurface: textWhite,
      error: errorColor,
      onError: Colors.white,
      primaryContainer: primaryBlueDark.withValues(alpha: 0.2),
      onPrimaryContainer: primaryBlueDark,
      secondaryContainer: primaryBlueDark.withValues(alpha: 0.2),
      onSecondaryContainer: primaryBlueDark,
      tertiaryContainer: primaryBlueDark.withValues(alpha: 0.2),
      onTertiaryContainer: primaryBlueDark,
      errorContainer: errorColor.withValues(alpha: 0.2),
      onErrorContainer: errorColor,
      surfaceContainerHighest: surfaceDarkAlt,
      onSurfaceVariant: textSecondary,
      outline: textSecondary.withValues(alpha: 0.5),
      outlineVariant: textSecondary.withValues(alpha: 0.3),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: surfaceLight,
      onInverseSurface: textPrimary,
      inversePrimary: primaryBlue,
      surfaceTint: primaryBlueDark,
    ),
    scaffoldBackgroundColor: backgroundDark,
    extensions: [CustomThemeExtension.darkMode],
    appBarTheme: AppBarTheme(
      backgroundColor: surfaceDark,
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.3),
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.15,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      iconTheme: IconThemeData(color: Colors.white),
      centerTitle: false,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: textWhite,
      unselectedLabelColor: textSecondary,
      labelStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        letterSpacing: 0.5,
      ),
      unselectedLabelStyle: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 14,
        letterSpacing: 0.5,
      ),
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: primaryBlueDark,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.transparent,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlueDark,
        foregroundColor: textWhite,
        elevation: 3,
        shadowColor: primaryBlueDark.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          letterSpacing: 0.5,
        ),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: surfaceDark,
      modalBackgroundColor: surfaceDark,
      elevation: 12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surfaceDark,
      elevation: 12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: TextStyle(
        color: textSecondary,
        fontSize: 16,
        height: 1.4,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryBlueDark,
      foregroundColor: textWhite,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: textSecondary,
      tileColor: surfaceDark,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark;
        }
        return textSecondary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark.withValues(alpha: 0.3);
        }
        return surfaceDarkAlt;
      }),
    ),
    cardTheme: CardThemeData(
      color: surfaceDark,
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: textSecondary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primaryBlueDark, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    // Additional Material 3 component themes to prevent purple colors
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark;
        }
        return textSecondary;
      }),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primaryBlueDark,
      linearTrackColor: primaryBlueDark.withValues(alpha: 0.3),
      circularTrackColor: primaryBlueDark.withValues(alpha: 0.3),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primaryBlueDark,
      inactiveTrackColor: primaryBlueDark.withValues(alpha: 0.3),
      thumbColor: primaryBlueDark,
      overlayColor: primaryBlueDark.withValues(alpha: 0.1),
    ),
  );
}
