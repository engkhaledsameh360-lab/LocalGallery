import 'package:flutter/material.dart';
import '../../domain/entities/image_entity.dart';

class GalleryGridItem extends StatelessWidget {
  final ImageEntity image;
  final VoidCallback onTap;

  const GalleryGridItem({
    super.key,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: 'gallery_image_${image.id}',
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(20),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
            image: DecorationImage(
              image: AssetImage(image.path),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
