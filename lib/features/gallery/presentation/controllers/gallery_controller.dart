import 'package:flutter/foundation.dart';
import '../../domain/entities/image_entity.dart';
import '../../data/repositories/gallery_repository.dart';

class GalleryController extends ChangeNotifier {
  final GalleryRepository _repository;
  
  GalleryController(this._repository) {
    _loadImages();
  }

  List<ImageEntity> _images = [];
  List<ImageEntity> get images => _images;

  bool _isGridView = true;
  bool get isGridView => _isGridView;

  void _loadImages() {
    _images = _repository.getImages();
    notifyListeners();
  }

  void toggleView() {
    _isGridView = !_isGridView;
    notifyListeners();
  }
}
