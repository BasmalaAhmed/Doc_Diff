import 'package:doc_diff_app/core/utils/app_colors.dart';
import 'package:doc_diff_app/core/utils/breakpoints.dart';
import 'package:flutter/material.dart';

class StartComparisonButton extends StatelessWidget {
  const StartComparisonButton({
    super.key,
    required this.canCompare,
    required this.onStart,
  });

  final bool canCompare;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < Breakpoints.mobile;
          final buttonWidth = isMobile ? constraints.maxWidth : 300.0;
          return SizedBox(
            width: buttonWidth,
            height: 50,
            child: FilledButton(
              onPressed: canCompare ? onStart : null,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: AppColors.primaryDisabled,
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('Start comparison'),
            ),
          );
        },
      ),
    );
  }
}
