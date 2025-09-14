import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/utils/colors.dart';

ThemeData lightTheme() {
  final ThemeData base = ThemeData.light(useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.light(
      primary: primaryBlue,
      onPrimary: Colors.white,
      secondary: primaryBlue,
      onSecondary: Colors.white,
      tertiary: primaryBlue,
      onTertiary: Colors.white,
      surface: backgroundLight,
      onSurface: textPrimary,
      error: errorColor,
      onError: Colors.white,
      primaryContainer: primaryBlue.withValues(alpha: 0.1),
      onPrimaryContainer: primaryBlue,
      secondaryContainer: primaryBlue.withValues(alpha: 0.1),
      onSecondaryContainer: primaryBlue,
      tertiaryContainer: primaryBlue.withValues(alpha: 0.1),
      onTertiaryContainer: primaryBlue,
      errorContainer: errorColor.withValues(alpha: 0.1),
      onErrorContainer: errorColor,
      surfaceContainerHighest: surfaceLight,
      onSurfaceVariant: textSecondary,
      outline: textSecondary.withValues(alpha: 0.5),
      outlineVariant: textSecondary.withValues(alpha: 0.3),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: surfaceDark,
      onInverseSurface: textWhite,
      inversePrimary: primaryBlueLight,
      surfaceTint: primaryBlue,
    ),
    scaffoldBackgroundColor: backgroundLight,
    extensions: [CustomThemeExtension.lightMode],
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundLight,
      foregroundColor: textPrimary,
      elevation: 0,
      scrolledUnderElevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.15,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      iconTheme: IconThemeData(color: textPrimary),
      centerTitle: false,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: backgroundLight,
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
        color: primaryBlue,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.transparent,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 2,
        shadowColor: primaryBlue.withValues(alpha: 0.3),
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
      backgroundColor: backgroundLight,
      modalBackgroundColor: backgroundLight,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: backgroundLight,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titleTextStyle: TextStyle(
        color: textPrimary,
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
      backgroundColor: primaryBlue,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: textSecondary,
      tileColor: backgroundLight,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue;
        }
        return Colors.grey[400];
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue.withValues(alpha: 0.3);
        }
        return Colors.grey[300];
      }),
    ),
    cardTheme: CardThemeData(
      color: backgroundLight,
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primaryBlue, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    // Additional Material 3 component themes to prevent purple colors
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue;
        }
        return textSecondary;
      }),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primaryBlue,
      linearTrackColor: primaryBlue.withValues(alpha: 0.3),
      circularTrackColor: primaryBlue.withValues(alpha: 0.3),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primaryBlue,
      inactiveTrackColor: primaryBlue.withValues(alpha: 0.3),
      thumbColor: primaryBlue,
      overlayColor: primaryBlue.withValues(alpha: 0.1),
    ),
  );
}
