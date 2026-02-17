import '../models/image_model.dart';

class ImageRepository {
  final List<ImageModel> _images = [];

  List<ImageModel> get images => _images;

  void addImage(ImageModel image) {
    _images.insert(0, image);
  }
}
