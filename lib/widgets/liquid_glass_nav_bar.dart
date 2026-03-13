import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// Liquid-Glass 스타일 네비게이션 바
///
/// 참고 이미지 기반 디자인:
/// - 둥근 pill 형태의 반투명 메인 바 (BackdropFilter 블러)
/// - 선택된 아이템: 흰색 pill 배경 + 아이콘 + 라벨 표시
/// - 비선택 아이템: 아이콘만 표시 (반투명 회색)
/// - 오른쪽에 분리된 원형 FAB (+) 버튼
/// - 부드러운 그림자와 glassmorphism 질감
class LiquidGlassNavBar extends StatelessWidget {
  /// 현재 선택된 탭 인덱스
  final int selectedIndex;

  /// 탭 선택 콜백
  final ValueChanged<int> onItemTapped;

  /// FAB (+) 버튼 콜백
  final VoidCallback onFabPressed;

  const LiquidGlassNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.onFabPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 28),
      child: Row(
        children: [
          // ============================================================
          // 메인 네비게이션 바 (Liquid-Glass)
          // ============================================================
          Expanded(
            child: _LiquidGlassBar(
              selectedIndex: selectedIndex,
              onItemTapped: onItemTapped,
            ),
          ),

          const SizedBox(width: 14),

          // ============================================================
          // 분리된 FAB (+) 버튼
          // ============================================================
          _FloatingActionButton(
            onPressed: onFabPressed,
          ),
        ],
      ),
    );
  }
}

/// 네비게이션 아이템 데이터
class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

/// 네비게이션 아이템 목록
const List<_NavItem> _navItems = [
  _NavItem(
    icon: Icons.home_outlined,
    activeIcon: Icons.home_rounded,
    label: '홈',
  ),
  _NavItem(
    icon: Icons.favorite_outline_rounded,
    activeIcon: Icons.favorite_rounded,
    label: '즐겨찾기',
  ),
  _NavItem(
    icon: Icons.settings_outlined,
    activeIcon: Icons.settings_rounded,
    label: '설정',
  ),
  _NavItem(
    icon: Icons.chat_bubble_outline_rounded,
    activeIcon: Icons.chat_bubble_rounded,
    label: '채팅',
  ),
];

/// Liquid-Glass 메인 바 위젯
///
/// BackdropFilter 블러와 반투명 배경으로
/// glassmorphism 질감을 구현한 메인 네비게이션 바
class _LiquidGlassBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const _LiquidGlassBar({
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            // 반투명 흰색 배경 (Liquid-Glass 느낌)
            color: Colors.white.withOpacity(0.55),
            borderRadius: BorderRadius.circular(40),
            // 미묘한 테두리 (유리 느낌 강화)
            border: Border.all(
              color: Colors.white.withOpacity(0.7),
              width: 1.5,
            ),
            // 부드러운 외부 그림자
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 24,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _navItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = index == selectedIndex;

              return _NavBarItem(
                item: item,
                isSelected: isSelected,
                onTap: () => onItemTapped(index),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

/// 개별 네비게이션 아이템 위젯
///
/// 선택 상태에 따라:
/// - 선택됨: 흰색 pill 배경 + 아이콘 + 라벨 (애니메이션 전환)
/// - 비선택: 아이콘만 표시 (반투명 회색)
class _NavBarItem extends StatelessWidget {
  final _NavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          // 선택된 아이템: 흰색 pill 배경
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(28),
          // 선택된 아이템에 미묘한 그림자
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 아이콘 (선택 상태에 따라 전환)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              transitionBuilder: (child, animation) {
                return ScaleTransition(
                  scale: animation,
                  child: child,
                );
              },
              child: Icon(
                isSelected ? item.activeIcon : item.icon,
                key: ValueKey(isSelected),
                size: 24,
                color: isSelected
                    ? AppColors.charcoal
                    : AppColors.mediumGray.withOpacity(0.7),
              ),
            ),

            // 라벨 (선택 시에만 표시, 애니메이션 전환)
            AnimatedSize(
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              child: isSelected
                  ? Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        item.label,
                        style: GoogleFonts.notoSansKr(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.charcoal,
                          letterSpacing: -0.2,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

/// 분리된 원형 FAB (+) 버튼
///
/// 테라코타(산호색) 그라데이션과
/// 부드러운 그림자, 누르기 피드백 포함
class _FloatingActionButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _FloatingActionButton({required this.onPressed});

  @override
  State<_FloatingActionButton> createState() => _FloatingActionButtonState();
}

class _FloatingActionButtonState extends State<_FloatingActionButton>
    with SingleTickerProviderStateMixin {
  /// 누르기 스케일 애니메이션 컨트롤러
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInBack,
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) {
        _scaleController.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _scaleController.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // 테라코타/산호색 그라데이션 (입체감)
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFEF8A7A), // 밝은 산호색 (상단 좌측 하이라이트)
                Color(0xFFE8706A), // 중간 산호색
                Color(0xFFD95F5A), // 진한 산호색 (하단 우측)
              ],
              stops: [0.0, 0.5, 1.0],
            ),
            // 부드러운 외부 그림자
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE8706A).withOpacity(0.35),
                blurRadius: 16,
                offset: const Offset(0, 6),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: const Color(0xFFE8706A).withOpacity(0.15),
                blurRadius: 4,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.add_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ),
    );
  }
}
