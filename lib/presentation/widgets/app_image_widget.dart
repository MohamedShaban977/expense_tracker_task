import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:expense_tracker_lite/gen/assets.gen.dart';
import 'package:expense_tracker_lite/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppImageWidget extends StatelessWidget {
  const AppImageWidget({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.color,
    this.isFile = false,
    this.fit = BoxFit.cover,
    this.radius = 0,
    this.errorWidget,
    this.badge,
    this.hidePlaceholderBackground = false,
  });

  final String url;
  final double? height;
  final double? width;
  final Color? color;
  final bool isFile;
  final BoxFit fit;
  final double radius;
  final Widget? errorWidget;
  final Widget? badge;
  final bool hidePlaceholderBackground;

  @override
  Widget build(BuildContext context) {
    final error =
        errorWidget ?? _ImageError(height: height, width: width, color: color);

    if (url.isEmpty) return error;

    Widget image = Image.asset(
      url,
      height: height,
      width: width,
      fit: fit,
      color: color,
      errorBuilder: (ctx, _, _) => error,
    );

    if (isFile) {
      image = Image.file(
        File(url),
        height: height,
        width: width,
        fit: fit,
        color: color,
      );
    } else if (url.contains('.svg')) {
      final colorFilter = color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null;
      image = url.contains('http')
          ? SvgPicture.network(
              url,
              height: height,
              width: width,
              colorFilter: colorFilter,
            )
          : SvgPicture.asset(
              url,
              height: height,
              width: width,
              colorFilter: colorFilter,
            );
    } else if (url.contains('http')) {
      image = CustomCachedImage(
        imageUrl: url,
        height: height,
        width: width,
        fit: fit,
        hidePlaceholderBackground: hidePlaceholderBackground,
      );
    } else if (_isBase64Image(url)) {
      String? base64String;
      if (url.startsWith('data:image/')) {
        final parts = url.split(',');
        if (parts.length > 1) {
          base64String = parts.last;
        }
      } else {
        base64String = url;
      }

      image = Image.memory(
        base64Decode(base64String ?? ''),
        height: height,
        width: width,
        fit: fit,
        color: color,
      );
    }

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
          ),
          clipBehavior: Clip.antiAlias,
          child: image,
        ),
        if (badge != null) Positioned(top: 0, right: 0, child: badge!),
      ],
    );
  }

  bool _isBase64Image(String url) {
    if (url.startsWith('data:image/') && url.contains('base64,')) {
      return true;
    }

    if (url.length % 4 == 0 &&
        RegExp(r'^[A-Za-z0-9+/]*={0,2}$').hasMatch(url)) {
      return true;
    }

    return false;
  }
}

class _ImageError extends StatelessWidget {
  const _ImageError({this.height = 0, this.width = 0, this.color});

  final double? height;
  final double? width;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Center(
        child: SvgPicture.asset(
          Assets.icons.homeTapIcon,
          colorFilter: ColorFilter.mode(
            color ?? ColorName.iconGray,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class CustomCachedImage extends StatelessWidget {
  const CustomCachedImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.hidePlaceholderBackground = false,
    this.customPlaceholder,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final bool hidePlaceholderBackground;
  final Widget? customPlaceholder;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(imageUrl ?? '');

    return CachedNetworkImage(
      imageUrl: imageUrl ?? '',
      fit: fit,
      width: width,
      height: height,
      cacheKey: uri?.path,
      errorWidget: (context, url, error) {
        return customPlaceholder ??
            _CustomImagePlaceholder(
              width: width,
              height: height,
              hidePlaceholderBackground: hidePlaceholderBackground,
            );
      },
      placeholder: (context, url) =>
          customPlaceholder ??
          _CustomImagePlaceholder(
            width: width,
            height: height,
            hidePlaceholderBackground: hidePlaceholderBackground,
          ),
    );
  }
}

class _CustomImagePlaceholder extends StatelessWidget {
  const _CustomImagePlaceholder({
    required this.width,
    required this.height,
    this.hidePlaceholderBackground = false,
  });

  final double? width;
  final double? height;
  final bool hidePlaceholderBackground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: hidePlaceholderBackground
            ? Colors.transparent
            : ColorName.colorCard,
      ),
      child: Center(child: SvgPicture.asset(Assets.icons.homeTapIcon)),
    );
  }
}
