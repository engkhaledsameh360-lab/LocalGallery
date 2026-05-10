import 'package:flutter/material.dart';
import '../../domain/entities/image_entity.dart';
import '../controllers/gallery_controller.dart';
import '../widgets/gallery_grid_item.dart';
import '../widgets/gallery_list_item.dart';
import 'image_detail_screen.dart';

class GalleryScreen extends StatefulWidget {
  final GalleryController controller;

  const GalleryScreen({super.key, required this.controller});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Local Gallery'),
        actions: [
          ListenableBuilder(
            listenable: widget.controller,
            builder: (context, _) {
              return IconButton(
                icon: Icon(
                  widget.controller.isGridView
                      ? Icons.view_list_rounded
                      : Icons.grid_view_rounded,
                ),
                onPressed: widget.controller.toggleView,
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final images = widget.controller.images;
          
          if (widget.controller.isGridView) {
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: images.length,
              itemBuilder: (context, index) {
                return GalleryGridItem(
                  image: images[index],
                  onTap: () => _openDetail(context, images, index),
                );
              },
            );
          } else {
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: images.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return GalleryListItem(
                  image: images[index],
                  onTap: () => _openDetail(context, images, index),
                );
              },
            );
          }
        },
      ),
    );
  }

  void _openDetail(BuildContext context, List<ImageEntity> images, int initialIndex) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ImageDetailScreen(
          images: images,
          initialIndex: initialIndex,
        ),
      ),
    );
  }
}
