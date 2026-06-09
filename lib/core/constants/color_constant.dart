import 'package:flutter/material.dart';

final ColorScheme colorScheme = ColorScheme(
  brightness: Brightness.light,
  
  // Primary (Periwinkle Blue)
  primary: const Color(0xFF6366F1),
  onPrimary: const Color(0xFFFFFFFF),
  
  // Secondary (Soft Off-White/Blue Canvas)
  secondary: const Color(0xFFEEF2FF),
  onSecondary: const Color(0xFF0F172A), 
  
  // Tertiary (Sage / Deep Slate Canvas Accent)
  tertiary: const Color(0xFFF0FDF4),
  onTertiary: const Color(0xFF64748B),

  // Background Surfaces (Clean light-grayish canvas)
  surface: const Color(0xFFF8FAFC), 
  onSurface: const Color(0xFF0F172A), // Crisp near-black text for "Aa" headlines
  
  // Error (Red action button shown in the UI)
  error: const Color(0xFFDC2626),
  onError: const Color(0xFFFFFFFF),
);
