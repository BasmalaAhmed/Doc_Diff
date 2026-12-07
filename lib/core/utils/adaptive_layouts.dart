import 'package:doc_diff_app/core/utils/breakpoints.dart';
import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.mobileLayout,
    required this.tabletLayout,
    required this.desktopLayout,
  });

  final WidgetBuilder mobileLayout, tabletLayout, desktopLayout;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constrains) {
        if (constrains.maxWidth < Breakpoints.mobile) {
          return mobileLayout(context);
        }
        else if (constrains.maxWidth < Breakpoints.tablet) {
          return tabletLayout(context);
        }
        else {
          return desktopLayout(context);
        }
      },
    );
  }
}