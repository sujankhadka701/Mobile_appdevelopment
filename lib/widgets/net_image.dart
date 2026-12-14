import 'package:flutter/material.dart';

/// Image.network with a loading spinner and a fallback icon if it fails.
class NetImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const NetImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget placeholder(Widget child) => Container(
          width: width,
          height: height,
          color: bg,
          child: Center(child: child),
        );

    if (url.isEmpty) return placeholder(const Icon(Icons.restaurant));

    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stack) =>
          placeholder(const Icon(Icons.broken_image_outlined)),
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return placeholder(const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ));
      },
    );
  }
}
