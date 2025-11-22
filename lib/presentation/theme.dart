import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:easacc_task/core/utils/extension_methods.dart';
import 'package:easacc_task/presentation/textstyles.dart';
import 'package:flutter/material.dart';

// Define a class to hold all theme configurations
class AppTheme {
  // // Light themes
  // static final ThemeData arabicThemeData = _createTheme('El Messiri', false);
  // static final ThemeData englishThemeData = _createTheme('Rooney Sans', false);

  // // Dark themes
  // static final ThemeData arabicDarkThemeData = _createTheme('El Messiri', true);
  // static final ThemeData englishDarkThemeData = _createTheme(
  //   'Rooney Sans',
  //   true,
  // );

  // Unified theme creation function
  static ThemeData _createTheme(String fontFamily, bool isDark) {
    // Define mode-specific colors and properties
    final scaffoldBgColor = isDark
        ? ColorsManager.darkScaffoldBgColor
        : ColorsManager.scaffoldBgColor;

    final textColor = isDark ? ColorsManager.white : ColorsManager.textBlack;

    final brightness = isDark ? Brightness.dark : Brightness.light;

    final surfaceColor = isDark
        ? ColorsManager.darkSurface
        : ColorsManager.white;

    final cardColor = isDark ? ColorsManager.darkSurface : ColorsManager.white;

    final primaryColor = isDark
        ? ColorsManager.secondary
        : ColorsManager.primary;

    final appBarBgColor = isDark
        ? ColorsManager.darkScaffoldBgColor
        : ColorsManager.scaffoldBgColor;

    final appBarForegroundColor = isDark
        ? ColorsManager.white
        : ColorsManager.textBlack;

    final navBarBgColor = isDark
        ? const Color(0xFF1E1E1E)
        : ColorsManager.white;

    final navBarIndicatorAlpha = isDark ? 0.3.toAlpha : 0.1.toAlpha;

    final valueIndicatorColor = isDark
        ? const Color(0xFF2C2C2C)
        : ColorsManager.textBlack;

    final valueIndicatorStrokeColor = isDark
        ? Colors.white70
        : ColorsManager.textBlack;

    final inactiveTrackColor = isDark
        ? Colors.grey[700]
        : ColorsManager.disabledGrey;

    final dialogBgColor = isDark
        ? ColorsManager.darkSurface
        : ColorsManager.white;

    final inputBorderColor = isDark
        ? ColorsManager.darkInputBorderGrey
        : ColorsManager.inputBorderGrey;

    final inputFillColor = isDark
        ? ColorsManager.darkInputBg
        : ColorsManager.white;

    final dividerThemeColor = ColorsManager.dividerColor;

    return ThemeData(
      cardColor: cardColor,
      dividerColor: ColorsManager.dividerColor,
      disabledColor: ColorsManager.lightGrey,
      splashColor: ColorsManager.darkInputBg,
      focusColor: ColorsManager.darkInputBg,
      hoverColor: ColorsManager.darkInputBg,
      primaryColor: primaryColor,
      splashFactory: InkRipple.splashFactory,
      highlightColor: isDark
          ? ColorsManager.darkInputBg
          : ColorsManager.primaryAccent,
      secondaryHeaderColor: isDark
          ? ColorsManager.lightGrey
          : ColorsManager.textDarkGrey,
      colorScheme: ColorScheme.fromSeed(
        outline: inputBorderColor,
        seedColor: ColorsManager.primary,
        primary: primaryColor,
        onPrimary: ColorsManager.white,
        secondary: ColorsManager.secondary,
        onSecondary: ColorsManager.white,
        tertiary: ColorsManager.green,
        tertiaryFixed: ColorsManager.yellow,
        onTertiary: isDark ? ColorsManager.white : ColorsManager.primary,
        brightness: brightness,
        tertiaryContainer: isDark
            ? ColorsManager.darkInputBg
            : ColorsManager.bgGrey,
        surface: surfaceColor,
        onSurface: textColor,
        onSurfaceVariant: isDark
            ? ColorsManager.lightGrey
            : ColorsManager.textGrey,
        shadow: isDark
            ? ColorsManager.secondaryAccent
            : ColorsManager.primaryAccent,
        error: ColorsManager.red,
        errorContainer: ColorsManager.redAccent,
        onErrorContainer: ColorsManager.red,
      ),
      dividerTheme: DividerThemeData(color: dividerThemeColor),
      listTileTheme: ListTileThemeData(
        tileColor: surfaceColor,
        titleTextStyle: TextStyleFactory.getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: textColor,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        minVerticalPadding: 12,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          iconColor: isDark ? ColorsManager.white : ColorsManager.textBlack,
          disabledIconColor: isDark
              ? ColorsManager.white.withAlpha(0.18.toAlpha)
              : ColorsManager.disabledGrey,
          iconSize: 22,
          iconAlignment: IconAlignment.start,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: ColorsManager.secondary,
          foregroundColor: ColorsManager.white,
          disabledForegroundColor: isDark
              ? ColorsManager.white.withAlpha(0.4.toAlpha)
              : ColorsManager.white,
          disabledBackgroundColor: isDark
              ? ColorsManager.darkdisabledGrey
              : ColorsManager.disabledGrey,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          fixedSize: const Size(double.infinity, 52),
          iconColor: isDark ? ColorsManager.white : ColorsManager.textBlack,
          disabledIconColor: isDark
              ? ColorsManager.white.withAlpha(0.18.toAlpha)
              : ColorsManager.disabledGrey,
          iconSize: 22,
          iconAlignment: IconAlignment.start,
          side: isDark
              ? BorderSide.none
              : const BorderSide(color: ColorsManager.buttonBorderGrey),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: isDark
                ? BorderSide.none
                : const BorderSide(color: ColorsManager.buttonBorderGrey),
          ),
          backgroundColor: isDark
              ? ColorsManager.white.withAlpha(0.18.toAlpha)
              : ColorsManager.white,
          foregroundColor: isDark
              ? ColorsManager.white
              : ColorsManager.textBlack,
          disabledForegroundColor: isDark
              ? ColorsManager.white.withAlpha(0.4.toAlpha)
              : ColorsManager.white,
          disabledBackgroundColor: isDark
              ? ColorsManager.white.withAlpha(0.18.toAlpha)
              : ColorsManager.disabledGrey,
        ),
      ),
      scaffoldBackgroundColor: scaffoldBgColor,
      iconTheme: IconThemeData(
        color: isDark ? ColorsManager.lightGrey : ColorsManager.textGrey,
      ),
      inputDecorationTheme: InputDecorationTheme(
        alignLabelWithHint: true,
        errorMaxLines: 2,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 12,
        ),
        errorStyle: TextStyleFactory.getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: ColorsManager.red,
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: ColorsManager.red),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: ColorsManager.red),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: inputBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: inputBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primaryColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: inputBorderColor),
        ),
        hintStyle: TextStyleFactory.getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: ColorsManager.textGrey,
        ),
        suffixIconConstraints: const BoxConstraints(
          // maxHeight: 44,
          maxWidth: 44,
        ),
        fillColor: inputFillColor,
        filled: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 84,
        backgroundColor: navBarBgColor,
        indicatorColor: ColorsManager.primary.withAlpha(navBarIndicatorAlpha),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyleFactory.getTextStyle(
            fontSize: 14,
            color: textColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        tilePadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        childrenPadding: const EdgeInsets.only(bottom: 12),
        backgroundColor: surfaceColor,
        collapsedBackgroundColor: surfaceColor,
        iconColor: isDark ? ColorsManager.white : ColorsManager.textBlack,
        collapsedIconColor: isDark
            ? ColorsManager.white
            : ColorsManager.textBlack,
        textColor: textColor,
      ),
      scrollbarTheme: ScrollbarThemeData(
        radius: const Radius.circular(20),
        thumbColor: WidgetStatePropertyAll(
          ColorsManager.secondary.withAlpha(0.6.toAlpha),
        ),
        thickness: const WidgetStatePropertyAll(4),
        crossAxisMargin: 8,
        mainAxisMargin: 0,
      ),
      sliderTheme: SliderThemeData(
        trackHeight: 2,
        rangeThumbShape: const RoundRangeSliderThumbShape(
          elevation: 1,
          enabledThumbRadius: 10,
        ),
        padding: EdgeInsets.zero,
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
        allowedInteraction: SliderInteraction.tapAndSlide,
        thumbShape: const RoundSliderThumbShape(
          elevation: 5,
          enabledThumbRadius: 10,
        ),
        trackShape: const RoundedRectSliderTrackShape(),
        tickMarkShape: const RoundSliderTickMarkShape(tickMarkRadius: 16),
        rangeTickMarkShape: const RoundRangeSliderTickMarkShape(
          tickMarkRadius: 16,
        ),
        showValueIndicator: ShowValueIndicator.onDrag,
        rangeTrackShape: const RoundedRectRangeSliderTrackShape(),
        valueIndicatorColor: valueIndicatorColor,
        valueIndicatorStrokeColor: valueIndicatorStrokeColor,
        valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
        rangeValueIndicatorShape: const PaddleRangeSliderValueIndicatorShape(),
        thumbColor: ColorsManager.white,
        inactiveTrackColor: inactiveTrackColor,
        thumbSize: const WidgetStatePropertyAll(Size(20, 20)),
        activeTrackColor: ColorsManager.secondary,
        minThumbSeparation: 20,
        valueIndicatorTextStyle: TextStyleFactory.getTextStyle(
          fontSize: 14,
          color: textColor,
          fontWeight: FontWeight.w400,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ColorsManager.primary,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: surfaceColor,
        foregroundColor: textColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: isDark
              ? BorderSide.none
              : const BorderSide(color: ColorsManager.buttonBorderGrey),
        ),
      ),
      cardTheme: CardThemeData(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        surfaceTintColor: Colors.transparent,
        color: cardColor,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: appBarBgColor,
        foregroundColor: appBarForegroundColor,
        surfaceTintColor: Colors.transparent,
      ),
      dialogTheme: DialogThemeData(backgroundColor: dialogBgColor),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: isDark ? ColorsManager.white : ColorsManager.textBlack,
        selectionColor: Colors.blueAccent,
        selectionHandleColor: primaryColor,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyleFactory.getTextStyle(
          fontSize: 16,
          color: textColor,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyleFactory.getTextStyle(
          fontSize: 14,
          color: textColor,
          fontWeight: FontWeight.w400,
        ),
        titleLarge: TextStyleFactory.getTextStyle(
          fontSize: 20,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyleFactory.getTextStyle(
          fontSize: 18,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyleFactory.getTextStyle(
          fontSize: 16,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      fontFamily: fontFamily,
    );
  }
}

// Main function to get the appropriate theme based on language and mode
ThemeData getTheme(String language, bool isDarkMode) {
  final bool isArabic = language.toLowerCase().startsWith('ar');

  if (isDarkMode) {
    return isArabic
        ? AppTheme._createTheme('El Messiri', true)
        : AppTheme._createTheme('Rooney Sans', true);
  } else {
    return isArabic
        ? AppTheme._createTheme('El Messiri', false)
        : AppTheme._createTheme('Rooney Sans', false);
  }
}
