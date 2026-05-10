import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/gallery/data/repositories/gallery_repository.dart';
import 'features/gallery/presentation/controllers/gallery_controller.dart';
import 'features/gallery/presentation/screens/gallery_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  final repository = GalleryRepository();
  final controller = GalleryController(repository);

  runApp(LocalGalleryApp(controller: controller));
}

class LocalGalleryApp extends StatelessWidget {
  final GalleryController controller;

  const LocalGalleryApp({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local Gallery',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: GalleryScreen(controller: controller),
    );
  }
}
