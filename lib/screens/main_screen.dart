import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../models/role_data.dart';
import '../widgets/role_card.dart';
import '../widgets/animated_blob.dart';
import '../widgets/liquid_glass_nav_bar.dart';

/// 메인 페이지 (역할 선택)
///
/// 레이아웃:
/// - AppBar: dark (#282828), "GuideUs" 로고 (좌), 아바타 (우)
/// - 헤더 섹션 (200px 높이):
///   - AnimatedBlob 배경 (terracotta)
///   - 질문 텍스트 "당신의 역할은 무엇인가요?"
/// - 역할 카드 리스트: RoleCard 위젯 4개
/// - LiquidGlassNavBar: 홈, 즐겨찾기, 설정, 채팅 + FAB(+)
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  /// 네비게이션 탭 선택 핸들러
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // 준비 중인 탭은 스낵바로 안내
    final labels = ['홈', '즐겨찾기 (준비 중)', '설정 (준비 중)', '채팅 (준비 중)'];
    if (index != 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(labels[index]),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  /// FAB (+) 버튼 핸들러
  void _onFabPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('새로 만들기 (준비 중)'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearWhite,
      // Scaffold의 기본 요소 대신 extendBody로 바디를 네비게이션 아래까지 확장
      extendBody: true,

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: AppColors.charcoal,
        elevation: 0,
        title: Text(
          'GuideUs',
          style: AppTextStyles.sectionLabel(color: Colors.white).copyWith(
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: AppColors.terracotta,
              radius: 18,
              child: Text(
                'U',
                style: AppTextStyles.buttonText(color: Colors.white),
              ),
            ),
          ),
        ],
      ),

      // ============================================================
      // BODY (Stack으로 콘텐츠 + 플로팅 네비게이션 바 오버레이)
      // ============================================================
      body: Stack(
        children: [
          // 스크롤 가능한 메인 콘텐츠
          SingleChildScrollView(
            child: Column(
              children: [
                // ============================================================
                // HEADER SECTION (헤더 섹션)
                // ============================================================
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.charcoal,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                  ),
                  child: Stack(
                    children: [
                      // AnimatedBlob 배경
                      Positioned(
                        top: -50,
                        right: -30,
                        child: const AnimatedBlob(
                          size: 180,
                          color: AppColors.terracotta,
                          blurSigma: 50,
                        ),
                      ),

                      // 질문 텍스트
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '당신의 역할은\n무엇인가요?',
                                style: AppTextStyles.pageTitle(
                                  color: Colors.white,
                                ),
                              )
                                  .animate()
                                  .fadeIn(
                                    duration: 400.ms,
                                    curve: Curves.easeOut,
                                  )
                                  .slideX(
                                    begin: -0.1,
                                    end: 0,
                                    duration: 500.ms,
                                    curve: Curves.easeOutCubic,
                                  ),
                              const SizedBox(height: 8),
                              Text(
                                '역할을 선택하여 가이드를 확인하세요',
                                style: AppTextStyles.bodyText(
                                  color: AppColors.lightGray,
                                ),
                              )
                                  .animate()
                                  .fadeIn(
                                    duration: 400.ms,
                                    delay: 100.ms,
                                    curve: Curves.easeOut,
                                  )
                                  .slideX(
                                    begin: -0.1,
                                    end: 0,
                                    duration: 500.ms,
                                    delay: 100.ms,
                                    curve: Curves.easeOutCubic,
                                  ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ============================================================
                // ROLE CARDS (역할 카드 리스트)
                // ============================================================
                ...RoleData.allRoles.asMap().entries.map((entry) {
                  final index = entry.key;
                  final role = entry.value;
                  return RoleCard(
                    role: role,
                    index: index,
                  );
                }),

                // 하단 네비게이션 바 공간 확보 (오버레이이므로 여유 공간 필요)
                const SizedBox(height: 120),
              ],
            ),
          ),

          // ============================================================
          // LIQUID-GLASS 네비게이션 바 (하단 오버레이)
          // ============================================================
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: LiquidGlassNavBar(
              selectedIndex: _selectedIndex,
              onItemTapped: _onItemTapped,
              onFabPressed: _onFabPressed,
            )
                .animate()
                .fadeIn(
                  duration: 500.ms,
                  delay: 300.ms,
                  curve: Curves.easeOut,
                )
                .slideY(
                  begin: 0.3,
                  end: 0,
                  duration: 500.ms,
                  delay: 300.ms,
                  curve: Curves.easeOutCubic,
                ),
          ),
        ],
      ),
    );
  }
}
