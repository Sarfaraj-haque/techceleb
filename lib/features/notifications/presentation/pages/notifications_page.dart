import 'package:flutter/material.dart';

import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Mark all read',
              style: TextStyle(color: AppTheme.primary, fontSize: 12),
            ),
          ),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          _NotifSection(title: 'Today', notifs: _todayNotifs),
          _NotifSection(title: 'This Week', notifs: _weekNotifs),
          _NotifSection(title: 'Earlier', notifs: _earlierNotifs),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  static final _todayNotifs = [
    _NotifData(
      user: DummyData.users[0],
      action: 'liked your post',
      detail: '"Just shipped a brand new design system..."',
      time: '2m ago',
      type: _NotifType.like,
      isRead: false,
    ),
    _NotifData(
      user: DummyData.users[2],
      action: 'started following you',
      detail: null,
      time: '18m ago',
      type: _NotifType.follow,
      isRead: false,
    ),
    _NotifData(
      user: DummyData.users[5],
      action: 'commented on your post',
      detail: '"This is absolutely stunning! Love the color palette"',
      time: '45m ago',
      type: _NotifType.comment,
      isRead: false,
    ),
    _NotifData(
      user: DummyData.users[1],
      action: 'mentioned you in a post',
      detail: '"@alex_rivera check this out!"',
      time: '1h ago',
      type: _NotifType.mention,
      isRead: true,
    ),
  ];

  static final _weekNotifs = [
    _NotifData(
      user: DummyData.users[3],
      action: 'liked your photo',
      detail: null,
      time: '2d ago',
      type: _NotifType.like,
      isRead: true,
    ),
    _NotifData(
      user: DummyData.users[4],
      action: 'started following you',
      detail: null,
      time: '3d ago',
      type: _NotifType.follow,
      isRead: true,
    ),
    _NotifData(
      user: DummyData.users[0],
      action: 'reposted your post',
      detail: '"Just shipped a brand new design system..."',
      time: '4d ago',
      type: _NotifType.repost,
      isRead: true,
    ),
  ];

  static final _earlierNotifs = [
    _NotifData(
      user: DummyData.users[2],
      action: 'liked your comment',
      detail: null,
      time: '1w ago',
      type: _NotifType.like,
      isRead: true,
    ),
    _NotifData(
      user: DummyData.users[1],
      action: 'followed you back',
      detail: null,
      time: '2w ago',
      type: _NotifType.follow,
      isRead: true,
    ),
  ];
}

class _NotifSection extends StatelessWidget {
  final String title;
  final List<_NotifData> notifs;

  const _NotifSection({required this.title, required this.notifs});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        ...notifs.map((n) => _NotifTile(data: n)),
      ],
    );
  }
}

enum _NotifType { like, comment, follow, mention, repost }

class _NotifData {
  final UserModel user;
  final String action;
  final String? detail;
  final String time;
  final _NotifType type;
  final bool isRead;

  const _NotifData({
    required this.user,
    required this.action,
    required this.detail,
    required this.time,
    required this.type,
    required this.isRead,
  });
}

class _NotifTile extends StatelessWidget {
  final _NotifData data;

  const _NotifTile({required this.data});

  IconData get _icon {
    switch (data.type) {
      case _NotifType.like:
        return Icons.favorite_rounded;
      case _NotifType.comment:
        return Icons.mode_comment_rounded;
      case _NotifType.follow:
        return Icons.person_add_rounded;
      case _NotifType.mention:
        return Icons.alternate_email_rounded;
      case _NotifType.repost:
        return Icons.repeat_rounded;
    }
  }

  Color get _iconColor {
    switch (data.type) {
      case _NotifType.like:
        return AppTheme.accent;
      case _NotifType.comment:
        return const Color(0xFF2196F3);
      case _NotifType.follow:
        return AppTheme.primary;
      case _NotifType.mention:
        return const Color(0xFFFF9800);
      case _NotifType.repost:
        return const Color(0xFF4CAF50);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: data.isRead
          ? Colors.transparent
          : AppTheme.primary.withValues(alpha: 0.05),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar with icon badge
          Stack(
            children: [
              AppAvatar(url: data.user.avatar, radius: 22),
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: _iconColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.bgDark, width: 2),
                  ),
                  child: Icon(_icon, color: Colors.white, size: 10),
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textPrimary,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(
                        text: data.user.name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' ${data.action}'),
                    ],
                  ),
                ),
                if (data.detail != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    data.detail!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  data.time,
                  style:
                      const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                ),
              ],
            ),
          ),

          if (!data.isRead)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(top: 4),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primary, AppTheme.accent],
                ),
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
