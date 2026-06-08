// lib/widgets/product_image.dart

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../theme.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final String category;
  final BoxFit fit;
  final double? width;
  final double? height;

  const ProductImage({
    super.key,
    required this.imageUrl,
    required this.category,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  bool get _isAsset => imageUrl.startsWith('assets/');

  IconData get _fallbackIcon {
    switch (category) {
      case 'Mechanical Keyboard':
        return Icons.keyboard_alt_outlined;
      case 'Desk Mat':
        return Icons.texture_outlined;
      default:
        return Icons.desk_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isAsset) {
      return Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _FallbackTile(icon: _fallbackIcon),
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 250),
      placeholder: (_, __) => Container(
        width: width,
        height: height,
        color: AppColors.surfaceAlt,
        child: const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.accent,
            ),
          ),
        ),
      ),
      errorWidget: (_, __, ___) => _FallbackTile(icon: _fallbackIcon),
    );
  }
}

class _FallbackTile extends StatelessWidget {
  final IconData icon;
  const _FallbackTile({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceAlt,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.accentDim,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.accent, size: 32),
        ),
      ),
    );
  }
}
