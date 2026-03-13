import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../models/role_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// 메인 화면 역할 카드
///
/// 각 역할별 고유 디자인:
/// - 팀장: dark (#282828) + terracotta (#D26F3B) accent
/// - 부팀장: sage gradient (#759D53 → #A0BB8B)
/// - 회계: warm blush (#F1CED7) + dark text
/// - 서기: dark + light sage accent stripe
class RoleCard extends StatelessWidget {
  /// 역할 데이터
  final RoleData role;

  /// 카드 인덱스 (staggered animation용)
  final int index;

  const RoleCard({
    super.key,
    required this.role,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/role/${role.id}');
      },
      child: Container(
        height: 180,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: _buildCardByRole(context),
      )
          .animate()
          .fadeIn(
            duration: 400.ms,
            delay: (index * 100).ms,
          )
          .slideX(
            begin: -0.2,
            end: 0,
            duration: 500.ms,
            delay: (index * 100).ms,
            curve: Curves.easeOutCubic,
          ),
    );
  }

  /// 역할별 카드 디자인 빌더
  Widget _buildCardByRole(BuildContext context) {
    switch (role.id) {
      case 'leader':
        return _buildLeaderCard(context);
      case 'sub-leader':
        return _buildSubLeaderCard(context);
      case 'accountant':
        return _buildAccountantCard(context);
      case 'secretary':
        return _buildSecretaryCard(context);
      default:
        return _buildDefaultCard(context);
    }
  }

  // ============================================================
  // 팀장 카드 (Dark + Terracotta Accent)
  // ============================================================
  Widget _buildLeaderCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Terracotta accent stripe
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 6,
              decoration: BoxDecoration(
                color: AppColors.terracotta,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
              ),
            ),
          ),
          // 내용
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      role.emoji,
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        role.name,
                        style: AppTextStyles.roleTitle(color: Colors.white),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.terracotta,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  role.shortDescription,
                  style: AppTextStyles.bodyText(color: AppColors.lightGray),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 부팀장 카드 (Sage Gradient)
  // ============================================================
  Widget _buildSubLeaderCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.sage,
            AppColors.lightSage,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.sage.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  role.emoji,
                  style: const TextStyle(fontSize: 48),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    role.name,
                    style: AppTextStyles.roleTitle(color: Colors.white),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              role.shortDescription,
              style: AppTextStyles.bodyText(
                color: Colors.white.withOpacity(0.9),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // 회계 카드 (Warm Blush + Dark Text)
  // ============================================================
  Widget _buildAccountantCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightBlush,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.blush.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // 배경 장식 원
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blush.withOpacity(0.3),
              ),
            ),
          ),
          // 내용
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      role.emoji,
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        role.name,
                        style: AppTextStyles.roleTitle(color: AppColors.charcoal),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.charcoal.withOpacity(0.6),
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  role.shortDescription,
                  style: AppTextStyles.bodyText(color: AppColors.charcoal),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 서기 카드 (Dark + Light Sage Accent Stripe)
  // ============================================================
  Widget _buildSecretaryCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.lightSage.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Light sage accent stripe
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 6,
              decoration: BoxDecoration(
                color: AppColors.lightSage,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
            ),
          ),
          // 내용
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      role.emoji,
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        role.name,
                        style: AppTextStyles.roleTitle(color: Colors.white),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.lightSage,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  role.shortDescription,
                  style: AppTextStyles.bodyText(color: AppColors.lightGray),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 기본 카드 (Fallback)
  // ============================================================
  Widget _buildDefaultCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  role.emoji,
                  style: const TextStyle(fontSize: 48),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    role.name,
                    style: AppTextStyles.roleTitle(color: AppColors.charcoal),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.mediumGray,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              role.shortDescription,
              style: AppTextStyles.bodyText(color: AppColors.charcoal),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
