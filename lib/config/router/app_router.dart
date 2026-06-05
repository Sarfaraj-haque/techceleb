import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/feed/presentation/pages/create_post_page.dart';
import '../../features/feed/presentation/pages/post_detail_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/messages/presentation/pages/chat_page.dart';
import '../../features/messages/presentation/pages/messages_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/profile/presentation/pages/edit_profile_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/search/presentation/pages/search_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../models/dummy_data.dart';
import 'router_const.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: RouteConst.splashPath,
    routes: [
      GoRoute(
        path: RouteConst.splashPath,
        name: RouteConst.splashName,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: RouteConst.loginPath,
        name: RouteConst.loginName,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RouteConst.signUpPath,
        name: RouteConst.signUpName,
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: RouteConst.homePath,
        name: RouteConst.homeName,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: RouteConst.createPostPath,
        name: RouteConst.createPostName,
        builder: (context, state) => const CreatePostPage(),
      ),
      GoRoute(
        path: RouteConst.postDetailPath,
        name: RouteConst.postDetailName,
        builder: (context, state) {
          final post = state.extra as PostModel;
          return PostDetailPage(post: post);
        },
      ),
      GoRoute(
        path: RouteConst.editProfilePath,
        name: RouteConst.editProfileName,
        builder: (context, state) => const EditProfilePage(),
      ),
      GoRoute(
        path: RouteConst.messagesPath,
        name: RouteConst.messagesName,
        builder: (context, state) => const MessagesPage(),
      ),
      GoRoute(
        path: RouteConst.chatPath,
        name: RouteConst.chatName,
        builder: (context, state) {
          final message = state.extra as MessageModel;
          return ChatPage(message: message);
        },
      ),
      GoRoute(
        path: RouteConst.notificationPath,
        name: RouteConst.notificationName,
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: RouteConst.searchPath,
        name: RouteConst.searchName,
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: RouteConst.profilePath,
        name: RouteConst.profileName,
        builder: (context, state) {
          final extras = state.extra as Map<String, dynamic>?;
          final user = extras?['user'] as UserModel?;
          final isCurrentUser = extras?['isCurrentUser'] as bool? ?? true;
          return ProfilePage(user: user, isCurrentUser: isCurrentUser);
        },
      ),
    ],
  );
}
