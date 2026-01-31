import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<Uint8List?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image == null) return null;

      return await image.readAsBytes();
    } catch (e) {
      throw Exception('Kamera açılırken bir hata oluştu: $e');
    }
  }

  Future<Uint8List?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image == null) return null;

      return await image.readAsBytes();
    } catch (e) {
      throw Exception('Galeri açılırken bir hata oluştu: $e');
    }
  }

  Future<Uint8List?> showImageSourceDialog({
    required bool useCamera,
  }) async {
    if (useCamera) {
      return await pickImageFromCamera();
    } else {
      return await pickImageFromGallery();
    }
  }
}
