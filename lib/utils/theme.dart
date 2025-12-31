import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Primary Blue Theme Colors
  static const Color primaryBlue = Color(0xFF1E3A8A);
  static const Color secondaryBlue = Color(0xFF3B82F6);
  static const Color lightBlue = Color(0xFF60A5FA);
  static const Color accentBlue = Color(0xFF93C5FD);
  static const Color darkBlue = Color(0xFF1E40AF);

  // Gradient Colors
  static const Color gradientStart = Color(0xFF1E3A8A);
  static const Color gradientMiddle = Color(0xFF2563EB);
  static const Color gradientEnd = Color(0xFF3B82F6);

  // Additional Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF3F4F6);
  static const Color darkGray = Color(0xFF6B7280);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Responsive sizing helpers
  static double responsiveWidth(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  static double responsiveHeight(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * (percentage / 100);
  }

  static double responsiveFontSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    // Scale font size based on screen width (375 is baseline iPhone size)
    return baseSize * (screenWidth / 375);
  }

  static EdgeInsets responsivePadding(
    BuildContext context, {
    double horizontal = 5.0,
    double vertical = 2.0,
  }) {
    return EdgeInsets.symmetric(
      horizontal: responsiveWidth(context, horizontal),
      vertical: responsiveHeight(context, vertical),
    );
  }

  static double responsiveBorderRadius(
      BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  static double responsiveIconSize(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  // Screen breakpoint helpers
  static bool isSmallScreen(BuildContext context) {
    return MediaQuery.of(context).size.width < 360;
  }

  static bool isMediumScreen(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 360 && width < 600;
  }

  static bool isLargeScreen(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600;
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 768;
  }

  // Get adaptive card width based on screen size
  static double getAdaptiveCardWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (isSmallScreen(context)) return screenWidth * 0.42;
    if (isMediumScreen(context)) return screenWidth * 0.4;
    return screenWidth * 0.35;
  }

  // Get adaptive grid count
  static int getAdaptiveGridCount(BuildContext context) {
    if (isTablet(context)) return 3;
    if (isMediumScreen(context)) return 2;
    return 2;
  }

  // Safe area constraints
  static double getMinCardHeight(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return screenHeight * 0.15;
  }

  static double getMaxCardHeight(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return screenHeight * 0.25;
  }

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: primaryBlue,
    scaffoldBackgroundColor: lightGray,
    colorScheme: const ColorScheme.light(
      primary: primaryBlue,
      secondary: secondaryBlue,
      surface: white,
      error: error,
    ),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      displayLarge: GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: primaryBlue,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: primaryBlue,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: primaryBlue,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: primaryBlue,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 16,
        color: darkGray,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14,
        color: darkGray,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: primaryBlue,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: white,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: secondaryBlue,
        foregroundColor: white,
        elevation: 4,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: white,
    ),
  );

  // Gradient Decorations
  static BoxDecoration gradientDecoration = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [gradientStart, gradientMiddle, gradientEnd],
    ),
  );

  static BoxDecoration glowDecoration = BoxDecoration(
    shape: BoxShape.circle,
    gradient: RadialGradient(
      colors: [
        lightBlue.withOpacity(0.8),
        secondaryBlue.withOpacity(0.6),
        primaryBlue.withOpacity(0.4),
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: lightBlue.withOpacity(0.6),
        blurRadius: 30,
        spreadRadius: 10,
      ),
      BoxShadow(
        color: secondaryBlue.withOpacity(0.4),
        blurRadius: 50,
        spreadRadius: 20,
      ),
    ],
  );
}
