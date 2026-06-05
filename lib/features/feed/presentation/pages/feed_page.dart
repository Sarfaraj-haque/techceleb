import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

import '../../../../config/router/router_const.dart';
import '../widgets/feed_app_bar.dart';
import '../widgets/story_list.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = DummyData.posts;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const FeedAppBar(),
          const StoryList(),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => PostCard(
                post: posts[index],
                onTap: () => context.pushNamed(
                  RouteConst.postDetailName,
                  extra: posts[index],
                ),
              ),
              childCount: posts.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}
