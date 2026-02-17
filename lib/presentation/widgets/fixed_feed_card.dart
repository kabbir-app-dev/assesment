import 'dart:convert';
import 'package:assesment/core/data/models/image_model.dart';
import 'package:flutter/material.dart';

class FixedFeedCard extends StatelessWidget {
  final ImageModel image;

  const FixedFeedCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.memory(base64Decode(image.base64), fit: BoxFit.contain),
      ),
    );
  }
}
