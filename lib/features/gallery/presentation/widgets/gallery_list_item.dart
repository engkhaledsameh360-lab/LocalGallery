import 'package:flutter/material.dart';
import '../../domain/entities/image_entity.dart';

class GalleryListItem extends StatelessWidget {
  final ImageEntity image;
  final VoidCallback onTap;

  const GalleryListItem({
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
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(20),
                blurRadius: 10,
                offset: const Offset(0, 5),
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
