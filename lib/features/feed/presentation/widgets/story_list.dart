import 'package:flutter/material.dart';
import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

class StoryList extends StatelessWidget {
  const StoryList({super.key});

  @override
  Widget build(BuildContext context) {
    final users = DummyData.users;
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          SizedBox(
            height: 96,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const BouncingScrollPhysics(),
              children: [
                StoryBubble(user: DummyData.currentUser, isOwn: true),
                ...users.map((u) => StoryBubble(user: u)),
              ],
            ),
          ),
          Container(height: 1, color: AppTheme.divider),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
