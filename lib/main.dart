import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'theme/app_theme.dart';
import 'router/app_router.dart';

void main() {
  // SystemChrome 설정
  WidgetsFlutterBinding.ensureInitialized();
  AppTheme.setSystemUIOverlayStyle();

  // flutter_animate hot reload 설정
  Animate.restartOnHotReload = true;

  runApp(const GuideUsApp());
}

/// GuideUs 앱
///
/// 대학생들을 위한 팀미팅 역할 가이드 앱
class GuideUsApp extends StatelessWidget {
  const GuideUsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GuideUs',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
