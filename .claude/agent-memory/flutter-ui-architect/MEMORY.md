# GuideUs Flutter 프로젝트 메모리

## 프로젝트 구조
- `lib/screens/`: landing_screen.dart (로그인 통합), main_screen.dart, role_detail_screen.dart
- `lib/widgets/`: frosted_glass_card.dart (FrostedGlassCard + FrostedGlassButton), animated_blob.dart, progressive_blur_image.dart, role_card.dart, liquid_glass_nav_bar.dart
- `lib/theme/`: app_colors.dart, app_text_styles.dart, app_theme.dart
- `lib/router/app_router.dart`: GoRouter 기반 라우팅 (/landing, /main, /role/:roleId)
- `lib/models/role_data.dart`: 역할 데이터 모델

## 라우팅
- go_router 사용, initialLocation: '/landing'
- 커스텀 FadeSlide 전환 (_buildPageWithTransition)
- /login 라우트 제거됨 (2026-03-13) - 랜딩 페이지에 로그인 통합

## 테마 시스템
- AppColors: charcoal(#282828), terracotta(#D26F3B), blush(#EFB9C6), sage(#759D53) 등
- AppTextStyles: Google Fonts 사용 (PlayfairDisplay heroTitle, NotoSansKr 본문)
- FrostedGlassCard: blurSigma 최대 12 제한 (assert)

## 주요 패키지
- google_fonts: ^6.1.0
- go_router: ^13.0.0
- flutter_animate: ^4.3.0
- shimmer: ^3.0.0

## 네비게이션
- LiquidGlassNavBar: 커스텀 플로팅 네비게이션 바 (liquid_glass_nav_bar.dart)
- 4개 탭: 홈, 즐겨찾기, 설정, 채팅 + 분리된 FAB(+) 버튼
- Stack + Positioned으로 body 위에 오버레이 배치 (extendBody: true)
- 선택된 아이템: 흰색 pill 배경 + 아이콘 + 라벨 (AnimatedContainer 전환)
- FAB: 산호색 그라데이션, ScaleTransition 누르기 피드백

## 코딩 규칙
- 모든 주석/문서: 한국어
- withOpacity deprecated 경고 다수 존재 (info level, 기존 코드 전반)
- Animate.restartOnHotReload = true (main.dart)
