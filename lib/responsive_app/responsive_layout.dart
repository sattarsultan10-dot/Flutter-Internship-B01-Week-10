import 'package:advance_layout_and_responsive_design/responsive_app/adaptive_layout.dart';
import 'package:advance_layout_and_responsive_design/responsive_app/mobile_layout.dart';
import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return MobileLayout();
    } else {
      return AdaptiveLayout();
    }
  }
}
