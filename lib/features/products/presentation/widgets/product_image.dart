import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.path, this.height = 120});

  final String path;
  final double height;

  @override
  Widget build(BuildContext context) {
    // We use SVG placeholder asset by default.
    if (path.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(
        path,
        height: height,
        fit: BoxFit.contain,
      );
    }

    // If you later add PNG/JPG assets, this will also work.
    return Image.asset(
      path,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => SizedBox(
        height: height,
        child: const Center(child: Icon(Icons.image_not_supported_outlined)),
      ),
    );
  }
}
