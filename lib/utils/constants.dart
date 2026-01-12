import 'package:flutter/material.dart';

class AppConstants {
  // Colors - Green & White Theme
  static const Color primaryColor = Color(0xFF2E7D32); // Dark Green
  static const Color secondaryColor = Color(0xFF4CAF50); // Green
  static const Color accentColor = Color(0xFF8BC34A); // Light Green
  static const Color backgroundColor = Color(0xFFF5F5F5); // Light Grey
  static const Color cardColor = Colors.white;
  static const Color textColor = Color(0xFF212121); // Dark Grey
  static const Color subtitleColor = Color(0xFF757575); // Medium Grey
  static const Color borderColor = Color(0xFFE0E0E0); // Light Grey
  static const Color successColor = Color(0xFF4CAF50); // Green
  static const Color errorColor = Color(0xFFF44336); // Red
  static const Color warningColor = Color(0xFFFF9800); // Orange
  
  // Text Styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textColor,
  );
  
  static const TextStyle titleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textColor,
  );
  
  static const TextStyle subtitleStyle = TextStyle(
    fontSize: 14,
    color: subtitleColor,
  );
  
  static const TextStyle priceStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );
  
  static const TextStyle ratingStyle = TextStyle(
    fontSize: 14,
    color: warningColor,
    fontWeight: FontWeight.w500,
  );
  
  // Spacing
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  
  // API
  static const String baseUrl = 'https://dummyjson.com';
  static const String productsEndpoint = '/products';
  
  // Animation
  static const Duration animationDuration = Duration(milliseconds: 300);
}