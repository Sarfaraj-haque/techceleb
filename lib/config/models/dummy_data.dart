enum PostCategory { professional, entertainment, regular }

class UserModel {
  final String id;
  final String name;
  final String username;
  final String avatar;
  final String bio;
  final int followers;
  final int following;
  final int posts;
  final bool isVerified;
  bool isFollowing;
  final bool isProfessional;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.avatar,
    required this.bio,
    required this.followers,
    required this.following,
    required this.posts,
    this.isVerified = false,
    this.isFollowing = false,
    this.isProfessional = false,
  });
}

class PostModel {
  final String id;
  final UserModel author;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;
  final String timeAgo;
  bool isLiked;
  final PostCategory category;

  PostModel({
    required this.id,
    required this.author,
    required this.content,
    this.imageUrl,
    required this.likes,
    required this.comments,
    required this.timeAgo,
    this.isLiked = false,
    this.category = PostCategory.regular,
  });
}

class MessageModel {
  final String id;
  final UserModel user;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;

  MessageModel({
    required this.id,
    required this.user,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.isOnline = false,
  });
}

class CommentModel {
  final String id;
  final UserModel author;
  final String content;
  final String timeAgo;
  final int likes;

  CommentModel({
    required this.id,
    required this.author,
    required this.content,
    required this.timeAgo,
    this.likes = 0,
  });
}

// ─── Dummy Data ───────────────────────────────────────────────────────────────

class DummyData {
  static final UserModel currentUser = UserModel(
    id: 'u0',
    name: 'Alex Rivera',
    username: 'alex_rivera',
    avatar: 'https://i.pravatar.cc/150?img=12',
    bio: '✨ Designer & Developer  |  Building cool things  |  Coffee lover ☕',
    followers: 4821,
    following: 312,
    posts: 47,
    isVerified: true,
  );

  static final List<UserModel> users = [
    UserModel(
      id: 'u1',
      name: 'Sophia Chen',
      username: 'sophiachen',
      avatar: 'https://i.pravatar.cc/150?img=5',
      bio: 'UI/UX Designer 🎨 | Creating beautiful digital experiences',
      followers: 12400,
      following: 540,
      posts: 89,
      isVerified: true,
      isFollowing: true,
      isProfessional: true,
    ),
    UserModel(
      id: 'u2',
      name: 'Marcus Johnson',
      username: 'marcusj',
      avatar: 'https://i.pravatar.cc/150?img=8',
      bio: 'Full-stack dev 💻 | Open source enthusiast | Night coder',
      followers: 8760,
      following: 230,
      posts: 134,
      isVerified: false,
      isFollowing: false,
    ),
    UserModel(
      id: 'u3',
      name: 'Priya Sharma',
      username: 'priyasharma',
      avatar: 'https://i.pravatar.cc/150?img=20',
      bio: 'Tech entrepreneur 🚀 | Founder @TechLaunch | Speaker',
      followers: 31000,
      following: 890,
      posts: 212,
      isVerified: true,
      isFollowing: true,
      isProfessional: true,
    ),
    UserModel(
      id: 'u4',
      name: 'Liam Torres',
      username: 'liamtorres',
      avatar: 'https://i.pravatar.cc/150?img=15',
      bio: 'Photographer 📸 | Traveler | Capturing moments',
      followers: 5430,
      following: 400,
      posts: 67,
      isVerified: false,
      isFollowing: false,
    ),
    UserModel(
      id: 'u5',
      name: 'Emma Walsh',
      username: 'emmawalsh',
      avatar: 'https://i.pravatar.cc/150?img=47',
      bio: 'Content creator 🌟 | Lifestyle & Tech | Collab: dm me',
      followers: 22100,
      following: 1200,
      posts: 305,
      isVerified: true,
      isFollowing: false,
    ),
    UserModel(
      id: 'u6',
      name: 'Dev Patel',
      username: 'devpatel',
      avatar: 'https://i.pravatar.cc/150?img=33',
      bio: 'ML Engineer 🤖 | AI research | Building the future',
      followers: 9820,
      following: 300,
      posts: 58,
      isVerified: false,
      isFollowing: true,
      isProfessional: true,
    ),
  ];

  static List<PostModel> get posts => [
        PostModel(
          id: 'p1',
          author: users[0],
          content:
              'Just shipped a brand new design system for our app 🎨 After weeks of iteration, it\'s finally live. Clean, consistent, and accessible. Couldn\'t be happier! 🚀',
          imageUrl: 'https://picsum.photos/seed/design1/800/500',
          likes: 234,
          comments: 18,
          timeAgo: '2m ago',
          isLiked: true,
          category: PostCategory.professional,
        ),
        PostModel(
          id: 'p2',
          author: users[2],
          content:
              'Excited to announce our seed round 🎉 We\'ve raised \$2M to build the future of developer tooling. Thank you to every single person who believed in us from day one. 🙏',
          imageUrl: null,
          likes: 1523,
          comments: 87,
          timeAgo: '15m ago',
          isLiked: false,
          category: PostCategory.professional,
        ),
        PostModel(
          id: 'p3',
          author: users[3],
          content:
              'Golden hour never disappoints 🌅 Caught this shot during my morning hike today. Nature is the best designer.',
          imageUrl: 'https://picsum.photos/seed/golden/800/600',
          likes: 892,
          comments: 34,
          timeAgo: '1h ago',
          isLiked: false,
          category: PostCategory.entertainment,
        ),
        PostModel(
          id: 'p4',
          author: users[1],
          content:
              'Hot take: dark mode is not just aesthetic preference — it\'s an accessibility feature. Discuss. 👇',
          imageUrl: null,
          likes: 411,
          comments: 56,
          timeAgo: '3h ago',
          isLiked: true,
          category: PostCategory.regular,
        ),
        PostModel(
          id: 'p5',
          author: users[5],
          content:
              'Built a tiny RAG pipeline over the weekend using LLaMA 3 + FAISS. Performance is wild for local inference. Full blog post dropping tomorrow 🧠',
          imageUrl: 'https://picsum.photos/seed/ai1/800/450',
          likes: 678,
          comments: 42,
          timeAgo: '5h ago',
          isLiked: false,
          category: PostCategory.professional,
        ),
        PostModel(
          id: 'p6',
          author: users[4],
          content:
              'POV: It\'s 2 AM and you\'re still tweaking padding values 😅 The designer life is something else. But when it finally clicks — pure magic ✨',
          imageUrl: null,
          likes: 1102,
          comments: 93,
          timeAgo: '8h ago',
          isLiked: false,
          category: PostCategory.entertainment,
        ),
      ];

  static final List<MessageModel> messages = [
    MessageModel(
      id: 'm1',
      user: users[0],
      lastMessage: 'That design looks absolutely amazing! 🔥',
      time: '2m',
      unreadCount: 3,
      isOnline: true,
    ),
    MessageModel(
      id: 'm2',
      user: users[2],
      lastMessage: 'Can we hop on a quick call tomorrow?',
      time: '15m',
      unreadCount: 1,
      isOnline: true,
    ),
    MessageModel(
      id: 'm3',
      user: users[1],
      lastMessage: 'Sent you the Figma file ✅',
      time: '1h',
      unreadCount: 0,
      isOnline: false,
    ),
    MessageModel(
      id: 'm4',
      user: users[4],
      lastMessage: 'Thanks for the collab! Let\'s do it again 🙌',
      time: '3h',
      unreadCount: 0,
      isOnline: false,
    ),
    MessageModel(
      id: 'm5',
      user: users[3],
      lastMessage: 'Check out this article I found 👀',
      time: '1d',
      unreadCount: 0,
      isOnline: true,
    ),
    MessageModel(
      id: 'm6',
      user: users[5],
      lastMessage: 'The PR is ready for review when you get a chance',
      time: '2d',
      unreadCount: 0,
      isOnline: false,
    ),
  ];

  static List<CommentModel> get comments => [
        CommentModel(
          id: 'c1',
          author: users[1],
          content:
              'This is absolutely stunning! Love the color palette you chose 💜',
          timeAgo: '5m ago',
          likes: 12,
        ),
        CommentModel(
          id: 'c2',
          author: users[5],
          content:
              'Congrats on shipping! The consistency across components is impressive.',
          timeAgo: '12m ago',
          likes: 8,
        ),
        CommentModel(
          id: 'c3',
          author: users[3],
          content: 'We need to collab! Reach out when you can 🚀',
          timeAgo: '20m ago',
          likes: 5,
        ),
      ];

  static String formatNumber(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}
