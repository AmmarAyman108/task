import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:task/core/constants/app_assets.dart';
import 'package:task/core/widgets/custom_loading.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  final double? height, width;
  final String image;
  const CustomCachedNetworkImage({
    super.key,
    required this.image,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: image,
      height: height,
      width: width,
      fit: BoxFit.cover,
      placeholder: (context, url) => CustomLoading(),
      errorWidget:
          (context, url, error) =>
              Image.asset(AppAssets.company, fit: BoxFit.cover),
    );
  }
}
