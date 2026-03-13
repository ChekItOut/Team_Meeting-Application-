import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/frosted_glass_card.dart';

/// 로그인 페이지
///
/// 레이아웃:
/// - 그라데이션 배경: roseWhite → nearWhite
/// - 상단: "GuideUs" 워드마크 (48px, Playfair)
/// - 중앙: Frosted glass 카드
///   - 제목 "시작하기"
///   - Google Sign-In 버튼
///   - 보안 안내 캡션
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.roseWhite,
              AppColors.nearWhite,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ============================================================
                  // WORDMARK (워드마크)
                  // ============================================================
                  Text(
                    'GuideUs',
                    style: AppTextStyles.heroTitleSmall(
                      color: AppColors.charcoal,
                    ),
                  )
                      .animate()
                      .fadeIn(
                        duration: 400.ms,
                        curve: Curves.easeOut,
                      )
                      .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1.0, 1.0),
                        duration: 500.ms,
                        curve: Curves.easeOutCubic,
                      ),

                  const SizedBox(height: 60),

                  // ============================================================
                  // FROSTED GLASS CARD (로그인 카드)
                  // ============================================================
                  FrostedGlassCard(
                    backgroundColor: Colors.white,
                    blurSigma: 12,
                    backgroundOpacity: 0.25,
                    borderOpacity: 0.4,
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // 제목
                        Text(
                          '시작하기',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.pageTitle(
                            color: AppColors.charcoal,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // 부제
                        Text(
                          '역할에 맞는 가이드를 확인하세요',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyText(
                            color: AppColors.mediumGray,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Google Sign-In 버튼
                        ElevatedButton(
                          onPressed: () {
                            context.push('/main');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.charcoal,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            shadowColor: AppColors.terracotta.withOpacity(0.4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Google 아이콘 (대체)
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Icon(
                                  Icons.g_mobiledata,
                                  color: AppColors.charcoal,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Google로 계속하기',
                                style: AppTextStyles.buttonTextLarge(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 보안 안내 캡션
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 14,
                              color: AppColors.mediumGray,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '안전하게 보호되는 개인정보',
                              style: AppTextStyles.caption(
                                color: AppColors.mediumGray,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(
                        duration: 400.ms,
                        delay: 200.ms,
                        curve: Curves.easeOut,
                      )
                      .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1.0, 1.0),
                        duration: 500.ms,
                        delay: 200.ms,
                        curve: Curves.easeOutCubic,
                      ),

                  const SizedBox(height: 40),

                  // ============================================================
                  // FOOTER TEXT (하단 텍스트)
                  // ============================================================
                  Text(
                    '처음이어도 괜찮아요\n함께 배워나가요',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyText(
                      color: AppColors.mediumGray,
                    ),
                  )
                      .animate()
                      .fadeIn(
                        duration: 400.ms,
                        delay: 400.ms,
                        curve: Curves.easeOut,
                      )
                      .slideY(
                        begin: 0.1,
                        end: 0,
                        duration: 500.ms,
                        delay: 400.ms,
                        curve: Curves.easeOutCubic,
                      ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
