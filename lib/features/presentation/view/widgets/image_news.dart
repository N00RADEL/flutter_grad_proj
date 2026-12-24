import 'package:flutter/material.dart';

class ImageNews extends StatelessWidget {
  const ImageNews({
    super.key,
    required this.image,
    this.height = 200,
    this.onError,
  });

  final String image;
  final double height;
  final VoidCallback? onError;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        image,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          if (onError != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) => onError!());
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}