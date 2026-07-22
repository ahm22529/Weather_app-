import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weather/core/utils/app_colors.dart';

class CustomImageHandler extends StatelessWidget {
  const CustomImageHandler(
    this.path, {
    super.key,
    this.fit = BoxFit.contain,
    this.height,
    this.width,
    this.color,
    this.errorWidget,
    this.placeholder,
  });

  static const Duration _fadeInDuration = Duration(milliseconds: 320);
  static const Duration _fadeOutDuration = Duration(milliseconds: 120);

  final dynamic path;
  final BoxFit fit;
  final double? height, width;
  final Color? color;
  final Widget? errorWidget;
  final Widget? placeholder;

  Widget _loadingPlaceholder() =>
      placeholder ??
      Center(
        child: SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.mainColor,
          ),
        ),
      );

  Widget _fallbackImage() {
    return errorWidget ??
        Icon(
          Icons.broken_image_outlined,
          size: height ?? width ?? 40,
          color: AppColors.textDarkGreyColor,
        );
  }

  @override
  Widget build(BuildContext context) {
    if (path == null) return _fallbackImage();

    if (path is String && path.trim().isEmpty) {
      return errorWidget ?? _fallbackImage();
    }

    if (path is File) {
      return Image.file(
        path,
        fit: fit,
        color: color,
        height: height,
        width: width,
        errorBuilder: (context, error, stackTrace) =>
            errorWidget ?? _fallbackImage(),
      );
    }

    if (path is Uint8List) {
      return Image.memory(
        path,
        fit: fit,
        color: color,
        height: height,
        width: width,
        errorBuilder: (context, error, stackTrace) =>
            errorWidget ?? _fallbackImage(),
      );
    }

    if (path is! String) return _fallbackImage();

    final String pathStr = path as String;

    if (pathStr.startsWith('http') ||
        pathStr.startsWith('https') ||
        pathStr.startsWith('www.')) {
      if (pathStr.endsWith('.svg')) {
        return SizedBox(
          height: height,
          width: width,
          child: SvgPicture.network(
            pathStr,
            fit: fit,
            height: height,
            width: width,
            placeholderBuilder: (context) => _loadingPlaceholder(),
            colorFilter:
                color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
          ),
        );
      }

      return CachedNetworkImage(
        imageUrl: pathStr,
        fit: fit,
        width: width,
        height: height,
        fadeInDuration: _fadeInDuration,
        fadeOutDuration: _fadeOutDuration,
        placeholder: (context, url) => _loadingPlaceholder(),
        errorWidget: (context, _, stackTrace) => errorWidget ?? _fallbackImage(),
      );
    }

    if (pathStr.startsWith('assets/') && pathStr.endsWith('.svg')) {
      return SvgPicture.asset(
        pathStr,
        fit: fit,
        colorFilter:
            color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
        height: height,
        width: width,
        placeholderBuilder: (context) => _loadingPlaceholder(),
        errorBuilder: (context, error, stackTrace) =>
            errorWidget ?? _fallbackImage(),
      );
    }

    return Image.asset(
      pathStr,
      fit: fit,
      color: color,
      height: height,
      width: width,
      errorBuilder: (context, error, stackTrace) =>
          errorWidget ?? _fallbackImage(),
    );
  }
}
