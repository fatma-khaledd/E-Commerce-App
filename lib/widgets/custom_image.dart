import 'package:cached_network_image_plus/flutter_cached_network_image_plus.dart';
import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  final String thumbnail;
  const CustomImage({super.key, required this.thumbnail});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CacheNetworkImagePlus(
        imageUrl: thumbnail,
        boxFit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}
