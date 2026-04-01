import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/role_selection_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/offer/presentation/screens/my_offers_screen.dart';
import '../../features/offer/presentation/screens/submit_offer_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/my_profile_screen.dart';
import '../../features/profile/presentation/screens/public_kreator_profile_screen.dart';
import '../../features/project/presentation/screens/create_project_screen.dart';
import '../../features/project/presentation/screens/incoming_offers_screen.dart';
import '../../features/project/presentation/screens/my_projects_screen.dart';
import '../../features/project/presentation/screens/project_detail_screen.dart';
import '../../features/review/presentation/screens/submit_review_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isAuthenticated = authState.valueOrNull?.session != null;
      final isAuthRoute = state.matchedLocation.startsWith('/login') ||
          state.matchedLocation.startsWith('/register') ||
          state.matchedLocation == '/splash';

      if (state.matchedLocation == '/splash') return null;

      if (!isAuthenticated && !isAuthRoute) return '/login';
      if (isAuthenticated && isAuthRoute) return '/home/feed';

      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
      GoRoute(
        path: '/register/role',
        builder: (_, state) {
          final extra = state.extra as Map<String, String>?;
          return RoleSelectionScreen(
            email: extra?['email'] ?? '',
            password: extra?['password'] ?? '',
            fullName: extra?['fullName'] ?? '',
          );
        },
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home/feed',
            builder: (_, __) => const HomeScreen(),
          ),
          GoRoute(
            path: '/home/projects/create',
            builder: (_, __) => const CreateProjectScreen(),
          ),
          GoRoute(
            path: '/home/projects/:id',
            builder: (_, state) =>
                ProjectDetailScreen(projectId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/home/projects/:id/offers',
            builder: (_, state) =>
                IncomingOffersScreen(projectId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/home/my-projects',
            builder: (_, __) => const MyProjectsScreen(),
          ),
          GoRoute(
            path: '/home/offers/submit/:projectId',
            builder: (_, state) =>
                SubmitOfferScreen(projectId: state.pathParameters['projectId']!),
          ),
          GoRoute(
            path: '/home/my-offers',
            builder: (_, __) => const MyOffersScreen(),
          ),
          GoRoute(
            path: '/home/profile',
            builder: (_, __) => const MyProfileScreen(),
          ),
          GoRoute(
            path: '/home/profile/edit',
            builder: (_, __) => const EditProfileScreen(),
          ),
          GoRoute(
            path: '/home/kreator/:id',
            builder: (_, state) =>
                PublicKreatorProfileScreen(kreatorId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/home/kreator/:id/review/:projectId',
            builder: (_, state) => SubmitReviewScreen(
              kreatorId: state.pathParameters['id']!,
              projectId: state.pathParameters['projectId']!,
            ),
          ),
        ],
      ),
    ],
  );
}

class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(currentProfileProvider).valueOrNull;
    final isUmkm = profile?.role == 'umkm';
    final location = GoRouterState.of(context).matchedLocation;

    int currentIndex = 0;
    if (location.startsWith('/home/my-projects') ||
        location.startsWith('/home/my-offers')) {
      currentIndex = 1;
    } else if (location.startsWith('/home/profile')) {
      currentIndex = 2;
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home/feed');
            case 1:
              context.go(isUmkm ? '/home/my-projects' : '/home/my-offers');
            case 2:
              context.go('/home/profile');
          }
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(isUmkm ? Icons.folder_outlined : Icons.description_outlined),
            activeIcon: Icon(isUmkm ? Icons.folder : Icons.description),
            label: isUmkm ? 'Proyek Saya' : 'Penawaran',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
