import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/router/router_const.dart';
import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';
import '../widgets/explore_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _searchController = TextEditingController();
  String _query = '';
  final List<String> _trendingTopics = [
    '🚀 Flutter 3.x',
    '🤖 AI Tools',
    '🎨 UI Design',
    '💻 Open Source',
    '📱 Mobile Dev',
    '⚡ Web3',
    '🧠 Machine Learning',
    '🌐 Cloud Native',
  ];

  List<UserModel> get _filteredUsers {
    if (_query.isEmpty) return DummyData.users;
    return DummyData.users
        .where((u) =>
            u.name.toLowerCase().contains(_query.toLowerCase()) ||
            u.username.toLowerCase().contains(_query.toLowerCase()) ||
            u.bio.toLowerCase().contains(_query.toLowerCase()))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: AppTheme.bgSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.divider),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                style:
                    const TextStyle(color: AppTheme.textPrimary, fontSize: 14),
                decoration: const InputDecoration(
                  hintText: 'Search people, topics...',
                  hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 14),
                  prefixIcon: Icon(Icons.search_rounded,
                      color: AppTheme.iconDefault, size: 20),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
        ),
      ),
      body: _query.isEmpty
          ? _EmptySearch(topics: _trendingTopics)
          : _SearchResults(users: _filteredUsers),
    );
  }
}

class _EmptySearch extends StatelessWidget {
  final List<String> topics;

  const _EmptySearch({required this.topics});

  @override
  Widget build(BuildContext context) {
    final posts = DummyData.posts.where((p) => p.imageUrl != null).toList();

    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        // Trending topics
        const SectionHeader(title: 'Trending Topics', actionLabel: 'See all'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: topics
                .map(
                  (t) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.divider),
                    ),
                    child: Text(
                      t,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),

        const SectionHeader(title: 'Suggested People', actionLabel: 'See all'),
        ...DummyData.users.take(4).map(
              (u) => UserTile(
                user: u,
                onTap: () => context.pushNamed(
                  RouteConst.profileName,
                  extra: {'user': u, 'isCurrentUser': false},
                ),
              ),
            ),

        const SectionHeader(title: 'Explore Posts'),
        GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.85,
          ),
          itemCount: posts.length,
          itemBuilder: (_, i) => ExploreCard(post: posts[i]),
        ),

        const SizedBox(height: 100),
      ],
    );
  }
}

class _SearchResults extends StatelessWidget {
  final List<UserModel> users;

  const _SearchResults({required this.users});

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded,
                color: AppTheme.textMuted, size: 52),
            const SizedBox(height: 12),
            const Text(
              'No users found',
              style: TextStyle(fontSize: 16, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              'Try a different search term',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: users.length,
      separatorBuilder: (_, __) => const Divider(
        color: AppTheme.divider,
        height: 1,
        indent: 72,
      ),
      itemBuilder: (context, i) => UserTile(
        user: users[i],
        onTap: () => context.pushNamed(
          RouteConst.profileName,
          extra: {'user': users[i], 'isCurrentUser': false},
        ),
      ),
    );
  }
}
