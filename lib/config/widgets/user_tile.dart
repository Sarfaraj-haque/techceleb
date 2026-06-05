import 'package:flutter/material.dart';

import '../models/dummy_data.dart';
import '../theme/app_theme.dart';
import 'app_avatar.dart';

class UserTile extends StatefulWidget {
  final UserModel user;
  final VoidCallback? onTap;

  const UserTile({super.key, required this.user, this.onTap});

  @override
  State<UserTile> createState() => _UserTileState();
}

class _UserTileState extends State<UserTile> {
  late bool _isFollowing;

  @override
  void initState() {
    super.initState();
    _isFollowing = widget.user.isFollowing;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondaryTextColor =
        isDark ? AppTheme.textSecondary : AppTheme.textSecondaryLight;
    final surfaceColor = isDark ? AppTheme.bgSurface : AppTheme.bgSurfaceLight;
    final dividerColor = isDark ? AppTheme.divider : AppTheme.dividerLight;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            AppAvatar(url: widget.user.avatar, radius: 24, showBorder: true),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.user.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (widget.user.isVerified) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.verified,
                            color: AppTheme.primary, size: 14),
                      ],
                    ],
                  ),
                  Text(
                    '@${widget.user.username}',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: secondaryTextColor),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => setState(() => _isFollowing = !_isFollowing),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: _isFollowing ? null : AppTheme.brandGradient,
                  color: _isFollowing ? surfaceColor : null,
                  borderRadius: BorderRadius.circular(20),
                  border: _isFollowing ? Border.all(color: dividerColor) : null,
                  boxShadow: _isFollowing
                      ? null
                      : [
                          BoxShadow(
                            color: AppTheme.primary.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                ),
                child: Text(
                  _isFollowing ? 'Following' : 'Follow',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _isFollowing ? secondaryTextColor : Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
