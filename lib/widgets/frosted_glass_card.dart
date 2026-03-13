import 'dart:ui';
import 'package:flutter/material.dart';

/// Frosted Glass (Glassmorphism) 효과 카드
///
/// BackdropFilter를 사용한 블러 효과와 반투명 배경으로
/// 2025 디자인 트렌드인 Glassmorphism을 구현
///
/// 성능 고려사항:
/// - 최대 sigma 12 제한 (GPU 성능)
/// - 한 화면에 3-4개 이하 권장
class FrostedGlassCard extends StatelessWidget {
  /// 카드 내부 위젯
  final Widget child;

  /// 카드 너비 (null이면 부모 크기에 맞춤)
  final double? width;

  /// 카드 높이 (null이면 내용물 크기에 맞춤)
  final double? height;

  /// 모서리 둥글기
  final double borderRadius;

  /// 블러 강도 (1.0 ~ 12.0 권장)
  final double blurSigma;

  /// 배경 투명도 (0.0 ~ 1.0)
  final double backgroundOpacity;

  /// 테두리 투명도 (0.0 ~ 1.0)
  final double borderOpacity;

  /// 배경 색상
  final Color backgroundColor;

  /// 테두리 색상
  final Color borderColor;

  /// 패딩
  final EdgeInsetsGeometry? padding;

  /// 마진
  final EdgeInsetsGeometry? margin;

  const FrostedGlassCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.borderRadius = 16.0,
    this.blurSigma = 10.0,
    this.backgroundOpacity = 0.15,
    this.borderOpacity = 0.3,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.white,
    this.padding,
    this.margin,
  }) : assert(blurSigma >= 0 && blurSigma <= 12,
            'blurSigma는 0~12 사이여야 합니다 (성능 고려)');

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blurSigma,
            sigmaY: blurSigma,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: backgroundColor.withOpacity(backgroundOpacity),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: borderColor.withOpacity(borderOpacity),
                width: 1.5,
              ),
              // 미묘한 그라데이션 오버레이
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  backgroundColor.withOpacity(backgroundOpacity * 0.8),
                  backgroundColor.withOpacity(backgroundOpacity * 0.4),
                ],
              ),
            ),
            padding: padding ?? const EdgeInsets.all(24),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Frosted Glass 버튼
///
/// CTA 버튼용으로 최적화된 Frosted Glass 스타일
class FrostedGlassButton extends StatelessWidget {
  /// 버튼 텍스트
  final String text;

  /// 버튼 클릭 핸들러
  final VoidCallback onPressed;

  /// 버튼 너비 (null이면 내용물 크기에 맞춤)
  final double? width;

  /// 버튼 높이
  final double height;

  /// 텍스트 스타일
  final TextStyle? textStyle;

  /// 아이콘 (선택사항)
  final IconData? icon;

  const FrostedGlassButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height = 56,
    this.textStyle,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedGlassCard(
      width: width,
      height: height,
      borderRadius: height / 2, // Pill shape
      blurSigma: 8.0,
      backgroundOpacity: 0.2,
      borderOpacity: 0.4,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(height / 2),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  text,
                  style: textStyle ??
                      const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
