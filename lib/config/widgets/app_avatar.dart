import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppAvatar extends StatelessWidget {
  final String url;
  final double radius;
  final bool showOnlineDot;
  final bool showBorder;

  const AppAvatar({
    super.key,
    required this.url,
    this.radius = 22,
    this.showOnlineDot = false,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const bgDark = AppTheme.bgDark;
    const bgLight = AppTheme.bgLight;
    const surfaceDark = AppTheme.bgSurface;
    const surfaceLight = AppTheme.bgSurfaceLight;

    return Stack(
      children: [
        Container(
          decoration: showBorder
              ? const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppTheme.brandGradient,
                )
              : null,
          padding: showBorder ? const EdgeInsets.all(2) : EdgeInsets.zero,
          child: CircleAvatar(
            radius: radius,
            backgroundColor: isDark ? surfaceDark : surfaceLight,
            backgroundImage: CachedNetworkImageProvider(url),
          ),
        ),
        if (showOnlineDot)
          Positioned(
            bottom: 1,
            right: 1,
            child: Container(
              width: radius * 0.45,
              height: radius * 0.45,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50),
                shape: BoxShape.circle,
                border: Border.all(color: isDark ? bgDark : bgLight, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
