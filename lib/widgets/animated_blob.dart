import 'dart:ui';
import 'package:flutter/material.dart';

/// 애니메이션 블러 Blob
///
/// 랜딩 페이지와 메인 화면 배경용 회전하는 블러 원형
/// - 회전 애니메이션 (6초 duration)
/// - 스케일 펄스 애니메이션 (6초 duration)
/// - ImageFilter.blur로 부드러운 가장자리
class AnimatedBlob extends StatefulWidget {
  /// Blob 크기
  final double size;

  /// Blob 색상
  final Color color;

  /// 블러 강도 (sigma)
  final double blurSigma;

  /// 회전 애니메이션 활성화
  final bool enableRotation;

  /// 스케일 펄스 애니메이션 활성화
  final bool enableScale;

  /// 애니메이션 지속 시간
  final Duration duration;

  const AnimatedBlob({
    super.key,
    required this.size,
    required this.color,
    this.blurSigma = 60.0,
    this.enableRotation = true,
    this.enableScale = true,
    this.duration = const Duration(seconds: 6),
  });

  @override
  State<AnimatedBlob> createState() => _AnimatedBlobState();
}

class _AnimatedBlobState extends State<AnimatedBlob>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _scaleController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // 회전 애니메이션 설정
    _rotationController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _rotationController,
        curve: Curves.linear,
      ),
    );

    // 스케일 펄스 애니메이션 설정
    _scaleController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.15)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.15, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_scaleController);

    // 애니메이션 시작 (무한 반복)
    if (widget.enableRotation) {
      _rotationController.repeat();
    }
    if (widget.enableScale) {
      _scaleController.repeat();
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_rotationController, _scaleController]),
      builder: (context, child) {
        return Transform.rotate(
          angle: widget.enableRotation ? _rotationAnimation.value * 2 * 3.14159 : 0,
          child: Transform.scale(
            scale: widget.enableScale ? _scaleAnimation.value : 1.0,
            child: child,
          ),
        );
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: widget.blurSigma,
            sigmaY: widget.blurSigma,
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.color.withOpacity(0.3),
            ),
          ),
        ),
      ),
    );
  }
}

/// 정적 블러 Blob (애니메이션 없음)
///
/// 성능을 위해 애니메이션이 필요 없는 경우 사용
class StaticBlob extends StatelessWidget {
  /// Blob 크기
  final double size;

  /// Blob 색상
  final Color color;

  /// 블러 강도 (sigma)
  final double blurSigma;

  const StaticBlob({
    super.key,
    required this.size,
    required this.color,
    this.blurSigma = 60.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.6),
            blurRadius: blurSigma,
            spreadRadius: blurSigma / 2,
          ),
        ],
      ),
    );
  }
}
