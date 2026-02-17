import 'dart:convert';
import 'package:assesment/core/data/models/image_model.dart';
import 'package:flutter/material.dart';

class DynamicFeedCard extends StatelessWidget {
  final ImageModel image;

  const DynamicFeedCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: image.aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.memory(base64Decode(image.base64), fit: BoxFit.cover),
      ),
    );
  }
}
