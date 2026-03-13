import 'package:flutter/material.dart';

/// GuideUs 앱 색상 시스템
///
/// 3단계 팔레트 구조:
/// - Primary: 주요 브랜드 색상 (charcoal, terracotta, blush, sage, lightGray)
/// - Secondary: 보조 색상 (mediumGray, peach, lightBlush, lightSage, offWhite)
/// - Tertiary: 배경 및 세부 색상 (coolGray, warmCream, roseWhite, mintGray, nearWhite)
class AppColors {
  // Private constructor - 인스턴스화 방지
  AppColors._();

  // ============================================================
  // PRIMARY COLORS (주요 브랜드 색상)
  // ============================================================

  /// 다크 배경, 주요 텍스트
  static const Color charcoal = Color(0xFF282828);

  /// 주요 액센트, CTA 버튼 (팀장 역할)
  static const Color terracotta = Color(0xFFD26F3B);

  /// 부드러운 핑크 (회계 역할)
  static const Color blush = Color(0xFFEFB9C6);

  /// 성공, 자연 느낌 (부팀장 역할)
  static const Color sage = Color(0xFF759D53);

  /// 밝은 회색
  static const Color lightGray = Color(0xFFD1D3D4);

  // ============================================================
  // SECONDARY COLORS (보조 색상)
  // ============================================================

  /// 중간 회색 (캡션, 비활성 텍스트)
  static const Color mediumGray = Color(0xFF939597);

  /// 복숭아 색
  static const Color peach = Color(0xFFE8A598);

  /// 연한 블러시
  static const Color lightBlush = Color(0xFFF1CED7);

  /// 연한 세이지 (서기 역할)
  static const Color lightSage = Color(0xFFA0BB8B);

  /// 오프 화이트
  static const Color offWhite = Color(0xFFF5F5F5);

  // ============================================================
  // TERTIARY COLORS (배경 및 세부 색상)
  // ============================================================

  /// 쿨 그레이
  static const Color coolGray = Color(0xFFBCBEC0);

  /// 따뜻한 크림
  static const Color warmCream = Color(0xFFF9F4F0);

  /// 로즈 화이트
  static const Color roseWhite = Color(0xFFF2E2E7);

  /// 민트 그레이
  static const Color mintGray = Color(0xFFD9E3D1);

  /// 거의 흰색 (앱 배경)
  static const Color nearWhite = Color(0xFFEAEBEC);

  // ============================================================
  // ROLE COLORS (역할별 색상 매핑)
  // ============================================================

  /// 팀장 역할 색상
  static const Color roleLeader = terracotta;

  /// 부팀장 역할 색상
  static const Color roleSubLeader = sage;

  /// 회계 역할 색상
  static const Color roleAccountant = blush;

  /// 서기 역할 색상
  static const Color roleSecretary = lightSage;

  // ============================================================
  // SEMANTIC COLORS (의미론적 색상)
  // ============================================================

  /// 성공 상태
  static const Color success = sage;

  /// 경고 상태
  static const Color warning = terracotta;

  /// 에러 상태
  static const Color error = Color(0xFFD84848);

  /// 정보 상태
  static const Color info = Color(0xFF5B9BD5);
}
