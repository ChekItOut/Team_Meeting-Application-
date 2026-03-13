import 'package:flutter/material.dart';

/// Progressive Blur 이미지
///
/// ShaderMask + LinearGradient를 사용하여
/// 중앙은 선명하고 하단으로 갈수록 투명해지는 효과
///
/// 사용처:
/// - Role Detail Screen의 SliverAppBar 배경
/// - 배경 색상과 자연스럽게 블렌딩
class ProgressiveBlurImage extends StatelessWidget {
  /// 배경 색상
  final Color backgroundColor;

  /// 그라데이션 시작 위치 (0.0 ~ 1.0)
  final double gradientStart;

  /// 그라데이션 끝 위치 (0.0 ~ 1.0)
  final double gradientEnd;

  /// 자식 위젯 (색상 원형 장식 등)
  final List<Widget>? children;

  const ProgressiveBlurImage({
    super.key,
    required this.backgroundColor,
    this.gradientStart = 0.3,
    this.gradientEnd = 1.0,
    this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // 배경 색상
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                backgroundColor,
                backgroundColor.withOpacity(0.8),
              ],
            ),
          ),
        ),

        // 장식 요소 (children)
        if (children != null) ...children!,

        // Progressive blur 효과
        Positioned.fill(
          child: ShaderMask(
            shaderCallback: (rect) {
              return LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(1.0), // 상단: 완전 불투명
                  Colors.black.withOpacity(0.0), // 하단: 완전 투명
                ],
                stops: [gradientStart, gradientEnd],
              ).createShader(rect);
            },
            blendMode: BlendMode.dstIn,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    backgroundColor,
                    backgroundColor.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Role Detail 화면용 Progressive Blur 헤더
///
/// 역할 색상을 배경으로 사용하고 블러 처리된 원형 장식 추가
class RoleProgressiveBlurHeader extends StatelessWidget {
  /// 역할 강조 색상
  final Color accentColor;

  /// 역할 이모지
  final String emoji;

  const RoleProgressiveBlurHeader({
    super.key,
    required this.accentColor,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return ProgressiveBlurImage(
      backgroundColor: accentColor,
      gradientStart: 0.4,
      gradientEnd: 0.95,
      children: [
        // 블러 처리된 원형 장식
        Positioned(
          top: 40,
          right: 30,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
            ),
          ),
        ),
        Positioned(
          top: 140,
          left: 40,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.1),
            ),
          ),
        ),
        Positioned(
          bottom: 60,
          right: 60,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.12),
            ),
          ),
        ),

        // 중앙 이모지
        Positioned.fill(
          child: Center(
            child: Text(
              emoji,
              style: const TextStyle(
                fontSize: 100,
                height: 1.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
