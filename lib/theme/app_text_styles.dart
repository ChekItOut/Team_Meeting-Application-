import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// GuideUs 앱 타이포그래피 시스템
///
/// 5단계 텍스트 스타일:
/// - heroTitle: 랜딩 페이지 히어로 텍스트 (90px)
/// - pageTitle: 페이지 제목 (32px)
/// - sectionLabel: 섹션 레이블 (20px)
/// - bodyText: 본문 텍스트 (15px)
/// - caption: 캡션, 보조 텍스트 (12px)
class AppTextStyles {
  // Private constructor - 인스턴스화 방지
  AppTextStyles._();

  // ============================================================
  // HERO TITLE (히어로 타이틀)
  // ============================================================

  /// 랜딩 페이지 "GuideUs" 워드마크용
  /// - 폰트: Playfair Display
  /// - 크기: 90px
  /// - 두께: 900 (Black)
  /// - 자간: -3.0 (타이트)
  static TextStyle heroTitle({Color color = AppColors.offWhite}) {
    return GoogleFonts.playfairDisplay(
      fontSize: 90,
      fontWeight: FontWeight.w900,
      color: color,
      letterSpacing: -3.0,
      height: 1.0,
    );
  }

  /// 작은 화면용 히어로 타이틀 (60px)
  static TextStyle heroTitleSmall({Color color = AppColors.offWhite}) {
    return GoogleFonts.playfairDisplay(
      fontSize: 60,
      fontWeight: FontWeight.w900,
      color: color,
      letterSpacing: -2.0,
      height: 1.0,
    );
  }

  // ============================================================
  // PAGE TITLE (페이지 제목)
  // ============================================================

  /// 각 페이지의 주요 제목
  /// - 폰트: Noto Sans KR
  /// - 크기: 32px
  /// - 두께: 700 (Bold)
  static TextStyle pageTitle({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.4,
      letterSpacing: -0.5,
    );
  }

  /// 중간 크기 페이지 제목 (24px)
  static TextStyle pageTitleMedium({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.4,
      letterSpacing: -0.3,
    );
  }

  // ============================================================
  // SECTION LABEL (섹션 레이블)
  // ============================================================

  /// 섹션 제목 및 레이블
  /// - 폰트: Noto Sans KR
  /// - 크기: 20px
  /// - 두께: 600 (SemiBold)
  static TextStyle sectionLabel({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.5,
      letterSpacing: -0.2,
    );
  }

  /// 작은 섹션 레이블 (18px)
  static TextStyle sectionLabelSmall({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.5,
      letterSpacing: -0.2,
    );
  }

  // ============================================================
  // BODY TEXT (본문 텍스트)
  // ============================================================

  /// 본문 텍스트 (한국어)
  /// - 폰트: Noto Sans KR
  /// - 크기: 15px
  /// - 두께: 400 (Regular)
  /// - 행간: 1.6 (한국어 최적화)
  static TextStyle bodyText({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      color: color,
      height: 1.6,
      letterSpacing: 0,
    );
  }

  /// 중간 두께 본문 텍스트
  static TextStyle bodyTextMedium({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: color,
      height: 1.6,
      letterSpacing: 0,
    );
  }

  /// 볼드 본문 텍스트
  static TextStyle bodyTextBold({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.6,
      letterSpacing: 0,
    );
  }

  // ============================================================
  // CAPTION (캡션)
  // ============================================================

  /// 캡션, 보조 정보 텍스트
  /// - 폰트: Noto Sans KR
  /// - 크기: 12px
  /// - 두께: 400 (Regular)
  /// - 색상: mediumGray (기본)
  static TextStyle caption({Color color = AppColors.mediumGray}) {
    return GoogleFonts.notoSansKr(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: color,
      height: 1.5,
      letterSpacing: 0,
    );
  }

  /// 중간 두께 캡션
  static TextStyle captionMedium({Color color = AppColors.mediumGray}) {
    return GoogleFonts.notoSansKr(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: color,
      height: 1.5,
      letterSpacing: 0,
    );
  }

  // ============================================================
  // BUTTON TEXT (버튼 텍스트)
  // ============================================================

  /// 주요 버튼 텍스트
  static TextStyle buttonTextLarge({Color color = Colors.white}) {
    return GoogleFonts.notoSansKr(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.0,
      letterSpacing: 0,
    );
  }

  /// 일반 버튼 텍스트
  static TextStyle buttonText({Color color = Colors.white}) {
    return GoogleFonts.notoSansKr(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.0,
      letterSpacing: 0,
    );
  }

  // ============================================================
  // SPECIAL TEXT (특수 텍스트)
  // ============================================================

  /// 이모지를 포함한 역할 제목
  static TextStyle roleTitle({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.3,
      letterSpacing: -0.5,
    );
  }

  /// 역할 설명
  static TextStyle roleDescription({Color color = AppColors.charcoal}) {
    return GoogleFonts.notoSansKr(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: color,
      height: 1.6,
      letterSpacing: 0,
    );
  }
}
