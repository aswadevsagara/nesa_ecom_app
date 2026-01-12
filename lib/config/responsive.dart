import 'package:flutter/material.dart';

class Responsive {
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }
  
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
  
  static bool isMobile(BuildContext context) {
    return screenWidth(context) < 600;
  }
  
  static bool isTablet(BuildContext context) {
    return screenWidth(context) >= 600 && screenWidth(context) < 1200;
  }
  
  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= 1200;
  }
  
  static double responsiveValue({
    required BuildContext context,
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    } else if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }
  
  static int responsiveIntValue({
    required BuildContext context,
    required int mobile,
    int? tablet,
    int? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    } else if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }
  
  // Return EdgeInsets instead of EdgeInsetsGeometry
  static EdgeInsets padding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: responsiveValue(
        context: context,
        mobile: 16,
        tablet: 32,
        desktop: 64,
      ),
    );
  }
  
  static double productCardWidth(BuildContext context) {
    if (isMobile(context)) {
      return screenWidth(context) / 2 - 24;
    } else if (isTablet(context)) {
      return screenWidth(context) / 3 - 32;
    } else {
      return screenWidth(context) / 4 - 48;
    }
  }
}