import 'package:flutter/material.dart';

/// AppColors defines the exact color palette for the application.
///
/// We avoid hardcoding colors inside widgets. Instead, we reference these constants.
/// This ensures consistency and makes it easy to change the app's look later.
class AppColors {
  // Primary Brand Colors
  static const Color primary = Color(0xFF0D47A1); // Deep Indigo
  static const Color primaryLight = Color(0xFF5472D3);
  static const Color primaryDark = Color(0xFF002171);

  // Backgrounds & Surfaces
  static const Color background = Color(
    0xFFF8F9FA,
  ); // Very light grey, almost white
  static const Color surface = Colors.white;
  static const Color surfaceVariant = Color(
    0xFFF1F3F5,
  ); // Slightly darker surface for cards

  // Text Colors
  static const Color textPrimary = Color(
    0xFF212529,
  ); // Dark grey, softer than pure black
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textLight = Colors.white;

  // Semantic Colors
  static const Color success = Color(0xFF2E7D32); // Green for Income
  static const Color error = Color(0xFFD32F2F); // Red for Expense
  static const Color warning = Color(0xFFF57C00); // Orange
  static const Color info = Color(0xFF0288D1); // Blue

  // Borders and Dividers
  static const Color border = Color(0xFFE9ECEF);
}
