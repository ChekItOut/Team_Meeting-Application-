import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../models/role_data.dart';
import '../widgets/role_card.dart';
import '../widgets/animated_blob.dart';

/// 메인 페이지 (역할 선택)
///
/// 레이아웃:
/// - AppBar: dark (#282828), "GuideUs" 로고 (좌), 아바타 (우)
/// - 헤더 섹션 (200px 높이):
///   - AnimatedBlob 배경 (terracotta)
///   - 질문 텍스트 "당신의 역할은 무엇인가요?"
/// - 역할 카드 리스트: RoleCard 위젯 4개
/// - BottomNavigationBar: 홈, 즐겨찾기, 설정
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // UI만 표시 (실제 기능 없음)
    String message = '';
    switch (index) {
      case 0:
        message = '홈';
        break;
      case 1:
        message = '즐겨찾기 (준비 중)';
        break;
      case 2:
        message = '설정 (준비 중)';
        break;
    }

    if (index != 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.nearWhite,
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
      // BODY
      // ============================================================
      body: SingleChildScrollView(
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

            const SizedBox(height: 80), // BottomNavigationBar 공간 확보
          ],
        ),
      ),

      // ============================================================
      // BOTTOM NAVIGATION BAR
      // ============================================================
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.terracotta,
        unselectedItemColor: AppColors.mediumGray,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: AppTextStyles.caption(color: AppColors.terracotta),
        unselectedLabelStyle: AppTextStyles.caption(color: AppColors.mediumGray),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_outline),
            activeIcon: Icon(Icons.bookmark),
            label: '즐겨찾기',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: '설정',
          ),
        ],
      ),
    );
  }
}
