import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../models/role_data.dart';
import '../widgets/progressive_blur_image.dart';
import '../widgets/frosted_glass_card.dart';

/// 역할 상세 페이지
///
/// 레이아웃:
/// - CustomScrollView:
///   - SliverAppBar (expandedHeight: 320px, pinned: true):
///     - 배경: ProgressiveBlurImage (role.accentColor)
///     - 역할 이모지 중앙
///     - leading: 뒤로가기 버튼
///   - SliverToBoxAdapter (흰색 콘텐츠 영역):
///     - 역할 태그 chip
///     - 역할 제목 + 짧은 설명
///     - 긴 설명
///     - "주요 업무" 섹션
///     - CTA 버튼 "✓ 역할 이해 완료"
class RoleDetailScreen extends StatelessWidget {
  /// 역할 데이터
  final RoleData role;

  const RoleDetailScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearWhite,
      body: CustomScrollView(
        slivers: [
          // ============================================================
          // SLIVER APP BAR (상단 헤더)
          // ============================================================
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: role.accentColor,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: RoleProgressiveBlurHeader(
                accentColor: role.accentColor,
                emoji: role.emoji,
              )
                  .animate()
                  .fadeIn(
                    duration: 300.ms,
                    curve: Curves.easeOut,
                  ),
            ),
          ),

          // ============================================================
          // CONTENT (콘텐츠 영역)
          // ============================================================
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.nearWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ============================================================
                    // ROLE TAG (역할 태그)
                    // ============================================================
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: role.accentColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: role.accentColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        role.name,
                        style: AppTextStyles.buttonText(
                          color: role.accentColor,
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(
                          duration: 400.ms,
                          delay: 200.ms,
                          curve: Curves.easeOut,
                        )
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          duration: 500.ms,
                          delay: 200.ms,
                          curve: Curves.easeOutCubic,
                        ),

                    const SizedBox(height: 24),

                    // ============================================================
                    // ROLE TITLE + SHORT DESCRIPTION (역할 제목 + 짧은 설명)
                    // ============================================================
                    Row(
                      children: [
                        Text(
                          role.emoji,
                          style: const TextStyle(fontSize: 40),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                role.name,
                                style: AppTextStyles.pageTitle(
                                  color: AppColors.charcoal,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                role.shortDescription,
                                style: AppTextStyles.bodyText(
                                  color: AppColors.mediumGray,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(
                          duration: 400.ms,
                          delay: 300.ms,
                          curve: Curves.easeOut,
                        )
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          duration: 500.ms,
                          delay: 300.ms,
                          curve: Curves.easeOutCubic,
                        ),

                    const SizedBox(height: 32),

                    // ============================================================
                    // LONG DESCRIPTION (긴 설명)
                    // ============================================================
                    Text(
                      role.longDescription,
                      style: AppTextStyles.bodyText(
                        color: AppColors.charcoal,
                      ),
                    )
                        .animate()
                        .fadeIn(
                          duration: 400.ms,
                          delay: 400.ms,
                          curve: Curves.easeOut,
                        )
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          duration: 500.ms,
                          delay: 400.ms,
                          curve: Curves.easeOutCubic,
                        ),

                    const SizedBox(height: 40),

                    // ============================================================
                    // KEY TASKS SECTION (주요 업무)
                    // ============================================================
                    Text(
                      '주요 업무',
                      style: AppTextStyles.sectionLabel(
                        color: AppColors.charcoal,
                      ),
                    )
                        .animate()
                        .fadeIn(
                          duration: 400.ms,
                          delay: 500.ms,
                          curve: Curves.easeOut,
                        )
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          duration: 500.ms,
                          delay: 500.ms,
                          curve: Curves.easeOutCubic,
                        ),

                    const SizedBox(height: 16),

                    // 주요 업무 카드 리스트
                    ...role.keyTasks.asMap().entries.map((entry) {
                      final index = entry.key;
                      final task = entry.value;
                      return _buildKeyTaskCard(task, index, role.accentColor);
                    }),

                    const SizedBox(height: 40),

                    // ============================================================
                    // CTA BUTTON (액션 버튼)
                    // ============================================================
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => context.pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: role.accentColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.check_circle, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              '역할 이해 완료',
                              style: AppTextStyles.buttonTextLarge(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(
                            duration: 400.ms,
                            delay: 800.ms,
                            curve: Curves.easeOut,
                          )
                          .slideY(
                            begin: 0.2,
                            end: 0,
                            duration: 500.ms,
                            delay: 800.ms,
                            curve: Curves.easeOutCubic,
                          ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 주요 업무 카드 빌더
  Widget _buildKeyTaskCard(String task, int index, Color accentColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FrostedGlassCard(
        backgroundColor: Colors.white,
        blurSigma: 8,
        backgroundOpacity: 0.5,
        borderOpacity: 0.2,
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Colored dot
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: accentColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 16),
            // Task text
            Expanded(
              child: Text(
                task,
                style: AppTextStyles.bodyText(
                  color: AppColors.charcoal,
                ),
              ),
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(
            duration: 400.ms,
            delay: (600 + index * 100).ms,
            curve: Curves.easeOut,
          )
          .slideX(
            begin: -0.1,
            end: 0,
            duration: 500.ms,
            delay: (600 + index * 100).ms,
            curve: Curves.easeOutCubic,
          ),
    );
  }
}
