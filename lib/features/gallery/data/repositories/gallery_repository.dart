import '../../domain/entities/image_entity.dart';

class GalleryRepository {
  List<ImageEntity> getImages() {
    return List.generate(24, (index) {
      return ImageEntity(
        id: index + 1,
        path: 'assets/images/${index + 1}.png',
      );
    });
  }
}
