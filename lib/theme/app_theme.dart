import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// GuideUs 앱 테마 설정
///
/// Material 기본 purple/blue 색상을 완전히 제거하고
/// 커스텀 색상 시스템으로 대체
class AppTheme {
  // Private constructor - 인스턴스화 방지
  AppTheme._();

  /// 라이트 테마
  static ThemeData get lightTheme {
    return ThemeData(
      // ============================================================
      // COLOR SCHEME (색상 스킴)
      // ============================================================
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        // Primary: terracotta (주요 액센트)
        primary: AppColors.terracotta,
        onPrimary: Colors.white,
        // Secondary: sage (보조 액센트)
        secondary: AppColors.sage,
        onSecondary: Colors.white,
        // Tertiary: blush (3차 액센트)
        tertiary: AppColors.blush,
        onTertiary: AppColors.charcoal,
        // Error
        error: AppColors.error,
        onError: Colors.white,
        // Surface: nearWhite (앱 배경)
        surface: AppColors.nearWhite,
        onSurface: AppColors.charcoal,
        // Surface variants
        surfaceContainerHighest: AppColors.offWhite,
        onSurfaceVariant: AppColors.mediumGray,
        // Outline
        outline: AppColors.lightGray,
        outlineVariant: AppColors.coolGray,
      ),

      // ============================================================
      // SCAFFOLD (스캐폴드)
      // ============================================================
      scaffoldBackgroundColor: AppColors.nearWhite,

      // ============================================================
      // APP BAR (앱 바)
      // ============================================================
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.charcoal,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.sectionLabel(color: Colors.white),
        iconTheme: const IconThemeData(
          color: Colors.white,
          size: 24,
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),

      // ============================================================
      // TEXT THEME (텍스트 테마)
      // ============================================================
      textTheme: TextTheme(
        displayLarge: AppTextStyles.heroTitle(),
        displayMedium: AppTextStyles.pageTitle(),
        displaySmall: AppTextStyles.pageTitleMedium(),
        headlineLarge: AppTextStyles.sectionLabel(),
        headlineMedium: AppTextStyles.sectionLabelSmall(),
        bodyLarge: AppTextStyles.bodyText(),
        bodyMedium: AppTextStyles.bodyTextMedium(),
        bodySmall: AppTextStyles.caption(),
        labelLarge: AppTextStyles.buttonTextLarge(),
        labelMedium: AppTextStyles.buttonText(),
      ),

      // ============================================================
      // BUTTON THEME (버튼 테마)
      // ============================================================
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.terracotta,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: AppTextStyles.buttonText(color: Colors.white),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.terracotta,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: AppTextStyles.buttonText(color: AppColors.terracotta),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.charcoal,
          side: const BorderSide(color: AppColors.lightGray, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: AppTextStyles.buttonText(color: AppColors.charcoal),
        ),
      ),

      // ============================================================
      // CARD THEME (카드 테마)
      // ============================================================
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // ============================================================
      // ICON THEME (아이콘 테마)
      // ============================================================
      iconTheme: const IconThemeData(
        color: AppColors.charcoal,
        size: 24,
      ),

      // ============================================================
      // DIVIDER THEME (구분선 테마)
      // ============================================================
      dividerTheme: const DividerThemeData(
        color: AppColors.lightGray,
        thickness: 1,
        space: 1,
      ),

      // ============================================================
      // BOTTOM NAVIGATION BAR (하단 네비게이션 바)
      // ============================================================
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.terracotta,
        unselectedItemColor: AppColors.mediumGray,
        selectedLabelStyle: AppTextStyles.caption(color: AppColors.terracotta),
        unselectedLabelStyle: AppTextStyles.caption(color: AppColors.mediumGray),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // ============================================================
      // INPUT DECORATION (입력 필드)
      // ============================================================
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.lightGray, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.lightGray, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.terracotta, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: AppTextStyles.bodyText(color: AppColors.mediumGray),
      ),

      // ============================================================
      // MISC (기타)
      // ============================================================
      useMaterial3: true,
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  /// 시스템 UI 오버레이 스타일 설정
  /// - Transparent status bar
  /// - Light icons (dark background용)
  static void setSystemUIOverlayStyle() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }
}
