import 'package:flutter/material.dart';
import 'package:notebook/theme/app_colors.dart';
class CoralWaveHeader extends StatelessWidget {
  final double height;
  const CoralWaveHeader({super.key, this.height = 96});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _WaveClipper(),
      child: Container(
        width: double.infinity,
        height: height,
        color: AppColors.coral,
      ),
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height * 0.78);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.58, size.width * 0.5, size.height * 0.78);
    path.quadraticBezierTo(size.width * 0.75, size.height * 0.98, size.width, size.height * 0.75);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

