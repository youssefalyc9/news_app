import 'package:flutter/material.dart';

class ImageNews extends StatelessWidget {
  const ImageNews({
    super.key,
    required this.image,
    this.height = 200,
  });

  final String image;
  final double height;

  static const String _fallbackCatImage =
      'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=800';

  @override
  Widget build(BuildContext context) {
    final imageUrl = image.trim().isEmpty ? _fallbackCatImage : image;

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        imageUrl,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          if (imageUrl != _fallbackCatImage) {
            return Image.network(
              _fallbackCatImage,
              height: height,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _errorPlaceholder(),
            );
          }
          return _errorPlaceholder();
        },
      ),
    );
  }

  Widget _errorPlaceholder() {
    return Container(
      height: height,
      width: double.infinity,
      color: Colors.grey[800],
      alignment: Alignment.center,
      child: const Icon(Icons.broken_image, color: Colors.white54, size: 40),
    );
  }
}