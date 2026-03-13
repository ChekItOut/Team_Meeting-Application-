import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/landing_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_screen.dart';
import '../screens/role_detail_screen.dart';
import '../models/role_data.dart';

/// GuideUs 앱 라우터 설정
///
/// 라우트 구조:
/// - /landing: 랜딩 페이지
/// - /login: 로그인 페이지
/// - /main: 메인 페이지 (역할 선택)
/// - /role/:roleId: 역할 상세 페이지
class AppRouter {
  // Private constructor - 인스턴스화 방지
  AppRouter._();

  /// GoRouter 인스턴스
  static final GoRouter router = GoRouter(
    initialLocation: '/landing',
    routes: [
      // ============================================================
      // LANDING SCREEN (랜딩 페이지)
      // ============================================================
      GoRoute(
        path: '/landing',
        name: 'landing',
        pageBuilder: (context, state) {
          return _buildPageWithTransition(
            context: context,
            state: state,
            child: const LandingScreen(),
          );
        },
      ),

      // ============================================================
      // LOGIN SCREEN (로그인 페이지)
      // ============================================================
      GoRoute(
        path: '/login',
        name: 'login',
        pageBuilder: (context, state) {
          return _buildPageWithTransition(
            context: context,
            state: state,
            child: const LoginScreen(),
          );
        },
      ),

      // ============================================================
      // MAIN SCREEN (메인 페이지)
      // ============================================================
      GoRoute(
        path: '/main',
        name: 'main',
        pageBuilder: (context, state) {
          return _buildPageWithTransition(
            context: context,
            state: state,
            child: const MainScreen(),
          );
        },
      ),

      // ============================================================
      // ROLE DETAIL SCREEN (역할 상세 페이지)
      // ============================================================
      GoRoute(
        path: '/role/:roleId',
        name: 'role-detail',
        pageBuilder: (context, state) {
          final roleId = state.pathParameters['roleId'] ?? '';
          final role = RoleData.findById(roleId);

          // 역할을 찾지 못한 경우 에러 처리
          if (role == null) {
            return _buildPageWithTransition(
              context: context,
              state: state,
              child: Scaffold(
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 48),
                      const SizedBox(height: 16),
                      Text(
                        '역할을 찾을 수 없습니다',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return _buildPageWithTransition(
            context: context,
            state: state,
            child: RoleDetailScreen(role: role),
          );
        },
      ),
    ],

    // ============================================================
    // ERROR HANDLING (에러 처리)
    // ============================================================
    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                '페이지를 찾을 수 없습니다',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                state.uri.toString(),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/landing'),
                child: const Text('홈으로 돌아가기'),
              ),
            ],
          ),
        ),
      );
    },
  );

  // ============================================================
  // CUSTOM TRANSITION (커스텀 페이지 전환)
  // ============================================================

  /// 커스텀 페이지 전환 빌더
  /// - FadeTransition + SlideTransition 조합
  /// - 350ms duration
  /// - Curves.easeOutCubic
  static CustomTransitionPage _buildPageWithTransition({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Fade transition
        final fadeAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        // Slide transition (위에서 아래로 약간)
        final slideAnimation = Tween<Offset>(
          begin: const Offset(0, 0.08), // 8% 위에서 시작
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
        );

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: child,
          ),
        );
      },
    );
  }
}
