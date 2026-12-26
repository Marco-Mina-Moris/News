import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import 'sample_data.dart';

/// Drawn picture for a sample article, so the demo downloads no photos.
class SamplePicture extends StatelessWidget {
  final String reference;
  final double height;

  const SamplePicture({super.key, required this.reference, required this.height});

  @override
  Widget build(BuildContext context) {
    final picture = SampleData.picture(reference);
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: picture.colors,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          _circle(height * 1.25, 0.08),
          _circle(height * 0.8, 0.12),
          Icon(picture.icon, size: height * 0.42, color: AppColors.whiteColor),
          Positioned(
            left: 10,
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.blackColor,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'SAMPLE',
                style: AppStyles.bold16White
                    .copyWith(fontSize: 11, letterSpacing: 0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size, double opacity) => OverflowBox(
        maxWidth: size,
        maxHeight: size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color.fromRGBO(255, 255, 255, opacity),
          ),
          child: SizedBox.square(dimension: size),
        ),
      );
}
