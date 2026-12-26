import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

/// Keeps a "sample articles" label above every screen of a demo build.
class SampleDataFrame extends StatelessWidget {
  final Widget child;

  const SampleDataFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: AppColors.blackColor,
          child: SafeArea(
            bottom: false,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                'Sample articles: fictional headlines and sources',
                textAlign: TextAlign.center,
                style: AppStyles.medium14White.copyWith(fontSize: 12),
              ),
            ),
          ),
        ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: child,
          ),
        ),
      ],
    );
  }
}
