import 'package:flutter/material.dart';

import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

class PostDetailPage extends StatelessWidget {
  final PostModel post;

  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            PostCard(post: post),
            const SectionHeader(title: 'Replies'),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              separatorBuilder: (_, __) =>
                  const Divider(color: AppTheme.divider, height: 1),
              itemBuilder: (context, index) {
                final user = DummyData.users[index];
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppAvatar(url: user.avatar, radius: 18),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(user.name,
                                    style:
                                        Theme.of(context).textTheme.titleSmall),
                                const SizedBox(width: 4),
                                Text('@${user.username} · 2h',
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'This is a great perspective on the tech industry! 🚀',
                              style: TextStyle(
                                  fontSize: 14, color: AppTheme.textPrimary),
                            ),
                            const SizedBox(height: 8),
                            const Row(
                              children: [
                                Icon(Icons.favorite_border,
                                    size: 16, color: AppTheme.iconDefault),
                                SizedBox(width: 4),
                                Text('12',
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.textSecondary)),
                                SizedBox(width: 16),
                                Icon(Icons.mode_comment_outlined,
                                    size: 16, color: AppTheme.iconDefault),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
            16, 8, 16, 8 + MediaQuery.of(context).viewInsets.bottom),
        decoration: const BoxDecoration(
          color: AppTheme.bgCard,
          border: Border(top: BorderSide(color: AppTheme.divider)),
        ),
        child: SafeArea(
          child: Row(
            children: [
              AppAvatar(url: DummyData.currentUser.avatar, radius: 16),
              const SizedBox(width: 12),
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Post your reply',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
              const Text(
                'Reply',
                style: TextStyle(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
