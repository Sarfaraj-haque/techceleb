import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/models/dummy_data.dart';
import 'package:techcelebso/config/router/router_const.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

import '../widgets/stat_item.dart';

class ProfilePage extends StatefulWidget {
  final UserModel? user;
  final bool isCurrentUser;

  const ProfilePage({super.key, this.user, this.isCurrentUser = true});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late bool _isFollowing;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _isFollowing = widget.user?.isFollowing ?? false;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  UserModel get _user => widget.user ?? DummyData.currentUser;

  @override
  Widget build(BuildContext context) {
    final posts = DummyData.posts
        .where((p) => p.author.id == _user.id || widget.isCurrentUser)
        .toList();
    final imagePosts = posts.where((p) => p.imageUrl != null).toList();

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (_, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppTheme.bgDark,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded),
              onPressed: () => context.pop(),
            ),
            actions: [
              if (widget.isCurrentUser)
                IconButton(
                  icon: const Icon(Icons.logout_outlined),
                  onPressed: () {
                    context.goNamed(RouteConst.loginName);
                  },
                ),
              IconButton(
                icon: const Icon(Icons.more_vert_rounded),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Cover
                  CachedNetworkImage(
                    imageUrl: 'https://picsum.photos/seed/${_user.id}/800/300',
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(
                      decoration:
                          const BoxDecoration(gradient: AppTheme.brandGradient),
                    ),
                  ),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppTheme.bgDark.withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        body: ListView(
          padding: EdgeInsets.zero,
          physics: const BouncingScrollPhysics(),
          children: [
            // Profile info section
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar + follow button row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppTheme.brandGradient,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: AppTheme.bgDark,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 38,
                            backgroundImage:
                                CachedNetworkImageProvider(_user.avatar),
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Action buttons
                      if (widget.isCurrentUser)
                        GestureDetector(
                          onTap: () =>
                              context.pushNamed(RouteConst.editProfileName),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 9),
                            decoration: BoxDecoration(
                              color: AppTheme.bgSurface,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppTheme.divider),
                            ),
                            child: const Text(
                              'Edit Profile',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ),
                        )
                      else ...[
                        GestureDetector(
                          onTap: () =>
                              setState(() => _isFollowing = !_isFollowing),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 9),
                            decoration: BoxDecoration(
                              gradient:
                                  _isFollowing ? null : AppTheme.brandGradient,
                              color: _isFollowing ? AppTheme.bgSurface : null,
                              borderRadius: BorderRadius.circular(20),
                              border: _isFollowing
                                  ? Border.all(color: AppTheme.divider)
                                  : null,
                              boxShadow: _isFollowing
                                  ? null
                                  : [
                                      BoxShadow(
                                        color: AppTheme.primary
                                            .withValues(alpha: 0.35),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                            ),
                            child: Text(
                              _isFollowing ? 'Following' : 'Follow',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: _isFollowing
                                    ? AppTheme.textSecondary
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppTheme.bgSurface,
                            borderRadius: BorderRadius.circular(19),
                            border: Border.all(color: AppTheme.divider),
                          ),
                          child: const Icon(
                            Icons.mail_outline_rounded,
                            color: AppTheme.iconDefault,
                            size: 18,
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Name
                  Row(
                    children: [
                      Text(_user.name,
                          style: Theme.of(context).textTheme.headlineLarge),
                      if (_user.isVerified) ...[
                        const SizedBox(width: 6),
                        const Icon(Icons.verified,
                            color: AppTheme.primary, size: 18),
                      ],
                    ],
                  ),
                  Text(
                    '@${_user.username}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Bio
                  Text(
                    _user.bio,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(height: 1.5),
                  ),

                  const SizedBox(height: 16),

                  // Stats
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.divider),
                    ),
                    child: Row(
                      children: [
                        StatItem(
                          count: DummyData.formatNumber(_user.posts),
                          label: 'Posts',
                        ),
                        _VerticalDivider(),
                        StatItem(
                          count: DummyData.formatNumber(_user.followers),
                          label: 'Followers',
                        ),
                        _VerticalDivider(),
                        StatItem(
                          count: DummyData.formatNumber(_user.following),
                          label: 'Following',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tab bar
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppTheme.divider),
                  bottom: BorderSide(color: AppTheme.divider),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(icon: Icon(Icons.grid_on_rounded, size: 22)),
                  Tab(icon: Icon(Icons.list_alt_rounded, size: 22)),
                ],
                indicatorColor: AppTheme.primary,
                indicatorWeight: 2,
                labelColor: AppTheme.primary,
                unselectedLabelColor: AppTheme.iconDefault,
              ),
            ),

            // Tab content (fixed height for embedded in ListView)
            SizedBox(
              height: 400,
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Grid
                  GridView.builder(
                    padding: const EdgeInsets.all(2),
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 2,
                      mainAxisSpacing: 2,
                    ),
                    itemCount: imagePosts.length < 9 ? imagePosts.length : 9,
                    itemBuilder: (_, i) => CachedNetworkImage(
                      imageUrl: imagePosts[i % imagePosts.length].imageUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                          Container(color: AppTheme.bgSurface),
                    ),
                  ),
                  // List
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(0),
                    itemCount: posts.length,
                    itemBuilder: (_, i) => PostCard(post: posts[i]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: AppTheme.divider);
  }
}
