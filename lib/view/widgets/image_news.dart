import 'package:flutter/material.dart';

class ImageNews extends StatelessWidget {
  const ImageNews({
    super.key,
    required this.image,
    this.height = 200,
  });

  final String image;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        image,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: height,
          width: double.infinity,
          color: Colors.grey[800],
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, color: Colors.white54, size: 40),
        ),
      ),
    );
  }
}