import 'package:flutter_test/flutter_test.dart';
import 'package:localgallery/main.dart';
import 'package:localgallery/features/gallery/data/repositories/gallery_repository.dart';
import 'package:localgallery/features/gallery/presentation/controllers/gallery_controller.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final repository = GalleryRepository();
    final controller = GalleryController(repository);

    await tester.pumpWidget(LocalGalleryApp(controller: controller));

    expect(find.text('Local Gallery'), findsWidgets);
  });
}
