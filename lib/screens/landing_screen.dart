import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/animated_blob.dart';

/// 랜딩 페이지 (로그인 통합)
///
/// 레이아웃:
/// - 전체 배경: #282828 (charcoal)
/// - AnimatedBlob 3개 배치 (blush, sage, terracotta)
/// - 중앙 히어로 콘텐츠:
///   - "Guide" (italic, offWhite)
///   - "Us" (terracotta, scale pulse 무한 반복)
///   - 한국어 부제
/// - 하단 로그인 영역:
///   - Frosted glass Google 로그인 버튼
///   - 보안 안내 캡션
///   - 하단 응원 메시지
class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen>
    with SingleTickerProviderStateMixin {
  /// Google 버튼 눌림 상태 애니메이션 컨트롤러
  late final AnimationController _pressController;

  /// 로그인 진행 중 상태
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  /// Google 로그인 처리
  void _handleGoogleSignIn() {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    // 로그인 성공 시 메인 페이지로 이동
    // 실제 Google Sign-In SDK 연동 시 이 부분을 교체
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        context.go('/main');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.charcoal,
      body: SafeArea(
        child: Stack(
          children: [
            // ============================================================
            // ANIMATED BLOBS (배경 유기적 블롭)
            // ============================================================
            Positioned(
              top: screenSize.height * 0.1,
              left: -50,
              child: const AnimatedBlob(
                size: 250,
                color: AppColors.blush,
                blurSigma: 70,
              ),
            ),
            Positioned(
              top: screenSize.height * 0.3,
              right: -30,
              child: const AnimatedBlob(
                size: 200,
                color: AppColors.sage,
                blurSigma: 65,
              ),
            ),
            Positioned(
              bottom: screenSize.height * 0.15,
              left: screenSize.width * 0.3,
              child: const AnimatedBlob(
                size: 180,
                color: AppColors.terracotta,
                blurSigma: 60,
              ),
            ),

            // ============================================================
            // MAIN CONTENT (메인 콘텐츠 레이아웃)
            // ============================================================
            Positioned.fill(
              child: Column(
                children: [
                  // 상단 여백 + 히어로 영역 (유연한 공간 차지)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // "Guide" 텍스트 — italic offWhite
                          Text(
                            'Guide',
                            style: AppTextStyles.heroTitle(
                              color: AppColors.offWhite,
                            ).copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          )
                              .animate()
                              .fadeIn(
                                duration: 500.ms,
                                curve: Curves.easeOut,
                              )
                              .slideY(
                                begin: -0.1,
                                end: 0,
                                duration: 600.ms,
                                curve: Curves.easeOutCubic,
                              ),

                          // "Us" 텍스트 — terracotta, 무한 pulse 애니메이션
                          Text(
                            'Us',
                            style: AppTextStyles.heroTitle(
                              color: AppColors.terracotta,
                            ),
                          )
                              .animate(
                                onPlay: (controller) => controller.repeat(),
                              )
                              .fadeIn(
                                duration: 500.ms,
                                delay: 200.ms,
                                curve: Curves.easeOut,
                              )
                              .slideY(
                                begin: -0.1,
                                end: 0,
                                duration: 600.ms,
                                delay: 200.ms,
                                curve: Curves.easeOutCubic,
                              )
                              .then(delay: 400.ms)
                              .scale(
                                begin: const Offset(1.0, 1.0),
                                end: const Offset(1.05, 1.05),
                                duration: 2000.ms,
                                curve: Curves.easeInOut,
                              )
                              .then()
                              .scale(
                                begin: const Offset(1.05, 1.05),
                                end: const Offset(1.0, 1.0),
                                duration: 2000.ms,
                                curve: Curves.easeInOut,
                              ),

                          const SizedBox(height: 40),

                          // 한국어 부제
                          Text(
                            '팀미팅을 처음 경험하는\n당신을 위한 가이드',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.sectionLabel(
                              color: AppColors.lightGray,
                            ),
                          )
                              .animate()
                              .fadeIn(
                                duration: 500.ms,
                                delay: 400.ms,
                                curve: Curves.easeOut,
                              )
                              .slideY(
                                begin: -0.1,
                                end: 0,
                                duration: 600.ms,
                                delay: 400.ms,
                                curve: Curves.easeOutCubic,
                              ),
                        ],
                      ),
                    ),
                  ),

                  // ============================================================
                  // LOGIN SECTION (하단 로그인 영역)
                  // ============================================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        // Google 로그인 버튼 — frosted glass 스타일
                        _buildGoogleSignInButton()
                            .animate()
                            .fadeIn(
                              duration: 500.ms,
                              delay: 800.ms,
                              curve: Curves.easeOut,
                            )
                            .slideY(
                              begin: 0.2,
                              end: 0,
                              duration: 600.ms,
                              delay: 800.ms,
                              curve: Curves.easeOutCubic,
                            ),

                        const SizedBox(height: 20),

                        // 보안 안내 캡션
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 13,
                              color: AppColors.coolGray.withOpacity(0.7),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '안전하게 보호되는 개인정보',
                              style: AppTextStyles.caption(
                                color: AppColors.coolGray.withOpacity(0.7),
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(
                              duration: 500.ms,
                              delay: 1000.ms,
                              curve: Curves.easeOut,
                            ),

                        const SizedBox(height: 16),

                        // 하단 응원 메시지
                        Text(
                          '처음이어도 괜찮아요, 함께 배워나가요',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption(
                            color: AppColors.mediumGray.withOpacity(0.6),
                          ),
                        )
                            .animate()
                            .fadeIn(
                              duration: 500.ms,
                              delay: 1100.ms,
                              curve: Curves.easeOut,
                            ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Google 로그인 버튼 위젯 (frosted glass 스타일)
  ///
  /// - BackdropFilter로 배경 블러 적용
  /// - 반투명 백색 배경 + 테두리 (glassmorphism)
  /// - 스케일 프레스 피드백 (0.96)
  /// - 로딩 상태 시 회전 인디케이터 표시
  Widget _buildGoogleSignInButton() {
    return GestureDetector(
      onTapDown: (_) => _pressController.forward(),
      onTapUp: (_) {
        _pressController.reverse();
        _handleGoogleSignIn();
      },
      onTapCancel: () => _pressController.reverse(),
      child: ScaleTransition(
        scale: Tween(begin: 1.0, end: 0.96).animate(
          CurvedAnimation(
            parent: _pressController,
            curve: Curves.easeOutBack,
            reverseCurve: Curves.easeInBack,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: double.infinity,
              height: 58,
              decoration: BoxDecoration(
                // 반투명 백색 배경 (glassmorphism)
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.18),
                    Colors.white.withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: _isLoading
                    // 로딩 인디케이터
                    ? SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      )
                    // Google 로그인 버튼 내용
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Google "G" 아이콘 컨테이너
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Center(
                              child: Text(
                                'G',
                                style: GoogleFonts.dmSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.charcoal,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          // 버튼 텍스트
                          Text(
                            'Google로 계속하기',
                            style: AppTextStyles.buttonTextLarge(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
