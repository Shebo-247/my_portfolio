import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, BoxConstraints constraints)
      mobile;
  final Widget Function(BuildContext context, BoxConstraints constraints)?
      tablet;
  final Widget Function(BuildContext context, BoxConstraints constraints)?
      desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppConstants.tabletBreakpoint) {
          return desktop?.call(context, constraints) ??
              tablet?.call(context, constraints) ??
              mobile(context, constraints);
        } else if (constraints.maxWidth >= AppConstants.mobileBreakpoint) {
          return tablet?.call(context, constraints) ??
              mobile(context, constraints);
        } else {
          return mobile(context, constraints);
        }
      },
    );
  }
}

extension ResponsiveExtension on BuildContext {
  bool get isMobile =>
      MediaQuery.of(this).size.width < AppConstants.mobileBreakpoint;
  bool get isTablet =>
      MediaQuery.of(this).size.width >= AppConstants.mobileBreakpoint &&
      MediaQuery.of(this).size.width < AppConstants.tabletBreakpoint;
  bool get isDesktop =>
      MediaQuery.of(this).size.width >= AppConstants.tabletBreakpoint;

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
}
