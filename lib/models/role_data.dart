import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// 팀미팅 역할 데이터 모델
class RoleData {
  /// 고유 ID (라우팅용)
  final String id;

  /// 역할 이름 (한국어)
  final String name;

  /// 역할 이모지
  final String emoji;

  /// 역할 강조 색상
  final Color accentColor;

  /// 짧은 설명 (한 줄)
  final String shortDescription;

  /// 긴 설명 (2-3문단)
  final String longDescription;

  /// 주요 업무 목록
  final List<String> keyTasks;

  const RoleData({
    required this.id,
    required this.name,
    required this.emoji,
    required this.accentColor,
    required this.shortDescription,
    required this.longDescription,
    required this.keyTasks,
  });

  // ============================================================
  // STATIC DATA (정적 더미 데이터)
  // ============================================================

  /// 모든 역할 데이터
  static final List<RoleData> allRoles = [
    teamLeader,
    subLeader,
    accountant,
    secretary,
  ];

  /// ID로 역할 찾기
  static RoleData? findById(String id) {
    try {
      return allRoles.firstWhere((role) => role.id == id);
    } catch (_) {
      return null;
    }
  }

  // ============================================================
  // ROLE DATA (역할 데이터)
  // ============================================================

  /// 팀장 👑
  static const RoleData teamLeader = RoleData(
    id: 'leader',
    name: '팀장',
    emoji: '👑',
    accentColor: AppColors.terracotta,
    shortDescription: '팀의 방향을 설정하고 의사결정을 주도합니다',
    longDescription: '''팀장은 팀미팅의 전반적인 흐름을 책임지며, 프로젝트의 성공을 위한 핵심 의사결정을 내립니다.

팀원들의 의견을 경청하면서도 최종 결정에 대한 책임을 지며, 팀의 목표를 명확히 설정하고 달성할 수 있도록 구성원들을 이끕니다.

갈등 상황에서는 중재자 역할을 수행하고, 프로젝트의 진행 상황을 지속적으로 모니터링하여 필요한 조치를 취합니다.''',
    keyTasks: [
      '회의 주재 및 안건 설정',
      '최종 의사결정 및 책임',
      '팀원 간 역할 분배 및 조율',
      '프로젝트 목표 설정',
      '진행 상황 모니터링 및 보고',
    ],
  );

  /// 부팀장 🤝
  static const RoleData subLeader = RoleData(
    id: 'sub-leader',
    name: '부팀장',
    emoji: '🤝',
    accentColor: AppColors.sage,
    shortDescription: '팀장을 보좌하고 팀원들의 의견을 수렴합니다',
    longDescription: '''부팀장은 팀장의 든든한 파트너로서, 팀장이 놓칠 수 있는 세부사항을 챙기고 팀원들의 의견을 적극적으로 수렴합니다.

팀장 부재 시 대리 역할을 수행하며, 팀원들과 팀장 사이의 원활한 소통을 돕는 가교 역할을 합니다.

팀 내 협업 문화를 조성하고, 팀원들이 자유롭게 의견을 나눌 수 있는 분위기를 만드는 것도 중요한 임무입니다.''',
    keyTasks: [
      '팀장 보좌 및 대리',
      '팀원 의견 수렴 및 전달',
      '회의록 검토 및 피드백',
      '팀 내 소통 활성화',
      '갈등 조정 지원',
    ],
  );

  /// 회계 💰
  static const RoleData accountant = RoleData(
    id: 'accountant',
    name: '회계',
    emoji: '💰',
    accentColor: AppColors.blush,
    shortDescription: '팀의 예산을 관리하고 지출 내역을 투명하게 기록합니다',
    longDescription: '''회계는 팀 프로젝트에 필요한 예산을 계획하고, 모든 지출 내역을 투명하게 관리합니다.

영수증 수집부터 정산까지 책임지며, 정기적으로 예산 사용 현황을 팀원들에게 공유합니다.

예산이 효율적으로 사용될 수 있도록 조언하고, 불필요한 지출을 방지하여 팀의 재정 건전성을 유지합니다.''',
    keyTasks: [
      '예산 계획 수립',
      '지출 내역 기록 및 관리',
      '영수증 수집 및 보관',
      '정산 보고서 작성',
      '예산 사용 현황 공유',
    ],
  );

  /// 서기 📝
  static const RoleData secretary = RoleData(
    id: 'secretary',
    name: '서기',
    emoji: '📝',
    accentColor: AppColors.lightSage,
    shortDescription: '회의 내용을 기록하고 중요한 결정사항을 문서화합니다',
    longDescription: '''서기는 모든 회의 내용을 정확하게 기록하고, 결정된 사항과 액션 아이템을 명확히 문서화합니다.

회의록을 작성하여 팀원 모두가 공유할 수 있도록 하며, 과거 회의 내용을 쉽게 찾아볼 수 있게 정리합니다.

팀의 중요한 결정사항과 진행 상황을 기록으로 남겨, 프로젝트의 히스토리를 체계적으로 관리합니다.''',
    keyTasks: [
      '회의록 작성 및 공유',
      '안건 및 액션 아이템 정리',
      '결정사항 문서화',
      '회의 자료 아카이빙',
      '다음 회의 일정 공지',
    ],
  );
}
