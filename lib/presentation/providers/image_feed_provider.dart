import 'dart:io';
import 'package:assesment/core/data/models/image_model.dart';
import 'package:assesment/core/data/repositories/image_repository.dart';
import 'package:flutter/material.dart';
import '../../core/utils/image_utils.dart';

class ImageFeedProvider extends ChangeNotifier {
  final ImageRepository _repo = ImageRepository();
  bool isLoading = false;

  List<ImageModel> get images => _repo.images;

  Future<void> addImage(File file) async {
    isLoading = true;
    notifyListeners();

    final base64 = await ImageUtils.fileToBase64(file);
    final ratio = await ImageUtils.getAspectRatio(file);

    _repo.addImage(ImageModel(base64: base64, aspectRatio: ratio));

    isLoading = false;
    notifyListeners();
  }
}
