import 'dart:convert';
import 'dart:io';
import 'dart:ui';

class ImageUtils {
  static Future<String> fileToBase64(File file) async {
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  static Future<double> getAspectRatio(File file) async {
    final bytes = await file.readAsBytes();
    final codec = await instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image.width / frame.image.height;
  }
}
