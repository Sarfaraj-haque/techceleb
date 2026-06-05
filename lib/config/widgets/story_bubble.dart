import 'package:flutter/material.dart';

import '../models/dummy_data.dart';
import '../theme/app_theme.dart';
import 'app_avatar.dart';

class StoryBubble extends StatelessWidget {
  final UserModel user;
  final bool isOwn;

  const StoryBubble({super.key, required this.user, this.isOwn = false});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? AppTheme.bgDark : AppTheme.bgLight;
    final labelColor =
        isDark ? AppTheme.textSecondary : AppTheme.textSecondaryLight;

    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: const BoxDecoration(
              gradient: AppTheme.brandGradient,
              shape: BoxShape.circle,
            ),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: isOwn
                  ? Stack(
                      children: [
                        AppAvatar(url: user.avatar, radius: 28),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: const BoxDecoration(
                              gradient: AppTheme.brandGradient,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.add,
                                color: Colors.white, size: 12),
                          ),
                        ),
                      ],
                    )
                  : AppAvatar(url: user.avatar, radius: 28),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 64,
            child: Text(
              isOwn ? 'Your Story' : user.name.split(' ')[0],
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: labelColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
