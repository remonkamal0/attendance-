// lib/core/responsive.dart
import 'package:flutter/material.dart';

class AppBreakpoints {
  static const double tablet  = 600;
  static const double desktop = 1024;
  static const double maxContentWidth = 1100; // للديسكتوب
}

extension ContextScreen on BuildContext {
  Size get screenSize => MediaQuery.of(this).size;
  bool get isMobile  => screenSize.width < AppBreakpoints.tablet;
  bool get isTablet  => screenSize.width >= AppBreakpoints.tablet && screenSize.width < AppBreakpoints.desktop;
  bool get isDesktop => screenSize.width >= AppBreakpoints.desktop;

  /// عدد الأعمدة الذكي للكروت
  int get gridColumns {
    if (isDesktop) return 2;
    if (isTablet)  return 2;
    return 1;
  }

  /// ارتفاع تشارت مناسب حسب الابعاد
  double chartHeight({double mobile=140, double tablet=170, double desktop=200}) {
    if (isDesktop) return desktop;
    if (isTablet)  return tablet;
    return mobile;
  }
}
