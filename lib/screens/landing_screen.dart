import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/animated_blob.dart';
import '../widgets/frosted_glass_card.dart';

/// 랜딩 페이지
///
/// 레이아웃:
/// - 전체 배경: #282828 (charcoal)
/// - AnimatedBlob 3-4개 배치
/// - 중앙 히어로 콘텐츠:
///   - "Guide" (italic, offWhite)
///   - "Us" (terracotta, scale pulse 무한 반복)
///   - 한국어 부제
/// - 하단 CTA 버튼: frosted glass pill "시작하기 →"
class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.charcoal,
      body: SafeArea(
        child: Stack(
          children: [
            // ============================================================
            // ANIMATED BLOBS (배경)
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
            // HERO CONTENT (중앙 콘텐츠)
            // ============================================================
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // "Guide" 텍스트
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

                  // "Us" 텍스트 (Pulse 애니메이션)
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

            // ============================================================
            // CTA BUTTON (하단)
            // ============================================================
            Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: Center(
                child: FrostedGlassButton(
                  text: '시작하기  →',
                  onPressed: () {
                    context.push('/login');
                  },
                  width: 240,
                  textStyle: AppTextStyles.buttonTextLarge(
                    color: Colors.white,
                  ),
                )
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
