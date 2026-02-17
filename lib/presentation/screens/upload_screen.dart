import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/image_feed_provider.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ImageFeedProvider>();

    return Scaffold(
      body: Center(
        child: provider.isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: () async {
                  final picker = ImagePicker();
                  final files = await picker.pickMultiImage();

                  if (files == null) return;

                  for (final file in files) {
                    await provider.addImage(File(file.path));
                  }

                  Navigator.pop(context);
                },
                child: const Text("Upload Images"),
              ),
      ),
    );
  }
}
