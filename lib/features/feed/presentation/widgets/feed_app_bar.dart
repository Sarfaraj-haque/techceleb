import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/router/router_const.dart';
import 'package:techcelebso/config/theme/app_theme.dart';

class FeedAppBar extends StatelessWidget {
  const FeedAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: AppTheme.bgDark,
      elevation: 0,
      title: ShaderMask(
        shaderCallback: (bounds) => AppTheme.brandGradient.createShader(bounds),
        child: const Text(
          'TechCeleb',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded, color: AppTheme.textPrimary),
          onPressed: () {
            context.pushNamed(RouteConst.searchName);
          },
        ),
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_none_rounded,
                  color: AppTheme.textPrimary),
              onPressed: () {
                context.pushNamed(RouteConst.notificationName);
              },
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 4),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppTheme.divider),
      ),
    );
  }
}
