import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../bloc/remedial_board_state.dart';
import 'task_card_widget.dart';

class MainBoardTab extends StatelessWidget {
  final RemedialBoardLoaded state;
  final Function(BuildContext, String, bool, String) onTaskTap;

  const MainBoardTab({super.key, required this.state, required this.onTaskTap});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            Text(
              'مرحباً بك!',
              style: AppTextStyles.h2Mob.copyWith(color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'اختر مهمتك التالية في رحلة التعلم الممتعة',
              style: AppTextStyles.pMob.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: const EdgeInsets.all(16),
              itemCount: state.tasks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return TaskCardWidget(
                  task: task,
                  onTap: () =>
                      onTaskTap(context, task.type, task.isLocked, task.id),
                );
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
