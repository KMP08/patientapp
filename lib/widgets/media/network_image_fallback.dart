import 'package:flutter/material.dart';

class NetworkImageFallback extends StatelessWidget {
  const NetworkImageFallback({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.height,
    this.width,
    this.borderRadius,
    this.onLoaded, // <--- ADD
  });

  final String url;
  final BoxFit fit;
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadius;

  // NEW: callback kapag fully loaded na ang image
  final VoidCallback? onLoaded; // <--- ADD

  @override
  Widget build(BuildContext context) {
    final img = Image.network(
      url,
      fit: fit,
      height: height,
      width: width,
      loadingBuilder: (c, w, p) {
        // kapag tapos na (p == null), i-fire ang onLoaded (next frame para safe)
        if (p == null) {
          if (onLoaded != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) => onLoaded!());
          }
          return w;
        }
        return Container(
          alignment: Alignment.center,
          height: height,
          width: width,
          child: const CircularProgressIndicator(strokeWidth: 2),
        );
      },
      errorBuilder: (_, __, ___) => Container(
        height: height,
        width: width,
        color: const Color(0xFFE5E7EB),
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image_outlined, color: Color(0xFF6B7280)),
      ),
    );

    if (borderRadius == null) return img;
    return ClipRRect(borderRadius: borderRadius!, child: img);
  }
}
