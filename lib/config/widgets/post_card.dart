import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/dummy_data.dart';
import '../theme/app_theme.dart';
import 'app_avatar.dart';

class PostCard extends StatefulWidget {
  final PostModel post;
  final VoidCallback? onTap;
  final bool isSelected;

  const PostCard({
    super.key,
    required this.post,
    this.onTap,
    this.isSelected = false,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard>
    with SingleTickerProviderStateMixin {
  late bool _liked;
  late int _likeCount;
  late AnimationController _heartController;
  late Animation<double> _heartAnim;

  @override
  void initState() {
    super.initState();
    _liked = widget.post.isLiked;
    _likeCount = widget.post.likes;
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _heartAnim = Tween<double>(begin: 1, end: 1.3)
        .chain(
          CurveTween(curve: Curves.elasticOut),
        )
        .animate(_heartController);
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likeCount += _liked ? 1 : -1;
    });
    if (_liked) {
      _heartController.forward().then((_) => _heartController.reverse());
    }
  }

  Decoration _getDecoration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark) {
      LinearGradient? gradient;
      if (widget.post.category == PostCategory.professional) {
        gradient = AppTheme.professionalGradient;
      } else if (widget.post.category == PostCategory.entertainment) {
        gradient = AppTheme.entertainmentGradient;
      }

      return BoxDecoration(
        color: gradient == null ? AppTheme.bgCard : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.isSelected ? AppTheme.gold : AppTheme.divider,
          width: widget.isSelected ? 2 : 1,
        ),
      );
    } else {
      // Light theme
      return BoxDecoration(
        color: AppTheme.bgCardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.isSelected ? AppTheme.gold : AppTheme.dividerLight,
          width: widget.isSelected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Determine text color based on background (if gradient, use white)
    final bool hasGradient = isDark && post.category != PostCategory.regular;
    final textColor = hasGradient
        ? Colors.white
        : (isDark ? AppTheme.textPrimary : AppTheme.textPrimaryLight);
    final secondaryTextColor = hasGradient
        ? Colors.white70
        : (isDark ? AppTheme.textSecondary : AppTheme.textSecondaryLight);
    final mutedTextColor = hasGradient
        ? Colors.white60
        : (isDark ? AppTheme.textMuted : AppTheme.textMutedLight);

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: _getDecoration(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
              child: Row(
                children: [
                  AppAvatar(
                      url: post.author.avatar,
                      radius: 20,
                      showBorder: !hasGradient),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              post.author.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: textColor),
                            ),
                            if (post.author.isVerified) ...[
                              const SizedBox(width: 4),
                              Icon(Icons.verified,
                                  color: hasGradient
                                      ? Colors.white
                                      : AppTheme.primary,
                                  size: 14),
                            ],
                          ],
                        ),
                        Text(
                          '@${post.author.username} · ${post.timeAgo}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: mutedTextColor),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.more_horiz, color: mutedTextColor, size: 20),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                post.content,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(height: 1.5, color: textColor),
              ),
            ),

            // Image
            if (post.imageUrl != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(0),
                  bottomRight: Radius.circular(0),
                ),
                child: CachedNetworkImage(
                  imageUrl: post.imageUrl!,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    height: 220,
                    color:
                        isDark ? AppTheme.bgSurface : AppTheme.bgSurfaceLight,
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    height: 220,
                    color:
                        isDark ? AppTheme.bgSurface : AppTheme.bgSurfaceLight,
                    child: Icon(Icons.image, color: mutedTextColor),
                  ),
                ),
              ),
            ],

            // Actions
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
              child: Row(
                children: [
                  // Like
                  _ActionButton(
                    icon: _liked ? Icons.favorite : Icons.favorite_border,
                    label: DummyData.formatNumber(_likeCount),
                    color: _liked
                        ? (hasGradient ? Colors.white : AppTheme.accent)
                        : (hasGradient
                            ? Colors.white70
                            : (isDark
                                ? AppTheme.iconDefault
                                : AppTheme.iconDefaultLight)),
                    onTap: _toggleLike,
                    scale: _heartAnim,
                  ),
                  const SizedBox(width: 4),
                  // Comment
                  _ActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: DummyData.formatNumber(post.comments),
                    color: hasGradient ? Colors.white70 : null,
                    onTap: () {},
                  ),
                  const SizedBox(width: 4),
                  // Share
                  _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    color: hasGradient ? Colors.white70 : null,
                    onTap: () {},
                  ),
                  const Spacer(),
                  _ActionButton(
                    icon: Icons.bookmark_border,
                    label: '',
                    color: hasGradient ? Colors.white70 : null,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;
  final Animation<double>? scale;

  const _ActionButton({
    required this.icon,
    required this.label,
    this.color,
    this.onTap,
    this.scale,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultColor =
        isDark ? AppTheme.iconDefault : AppTheme.iconDefaultLight;
    final labelColor =
        isDark ? AppTheme.textSecondary : AppTheme.textSecondaryLight;

    Widget iconWidget = Icon(icon, size: 20, color: color ?? defaultColor);
    if (scale != null) {
      iconWidget = ScaleTransition(scale: scale!, child: iconWidget);
    }
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Row(
          children: [
            iconWidget,
            if (label.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: color ?? labelColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
