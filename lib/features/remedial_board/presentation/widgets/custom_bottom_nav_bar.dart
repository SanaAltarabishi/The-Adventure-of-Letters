import 'package:flutter/material.dart';
import '../../../../../core/constants/app_fonts.dart';
import '../../../../../core/theme/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        color: AppColors.surfaceWhite,
        boxShadow: [
          BoxShadow(
            color: AppColors.blackWithOpacity10,
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(
                index: 0,
                icon: Icons.home_rounded,
                label: 'الرئيسية',
              ),
              _buildNavItem(
                index: 1,
                icon: Icons.bar_chart_rounded,
                label: 'التقارير',
              ),
              _buildNavItem(
                index: 2,
                icon: Icons.emoji_events_rounded,
                label: 'الجوائز',
              ),
              _buildNavItem(
                index: 3,
                icon: Icons.people_rounded,
                label: 'الأهل',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
   //   behavior: HitTestBehavior.opaque,
      child: Container(
     //   duration: const Duration(milliseconds: 250),
    //    curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.secondary : AppColors.transparent,
          borderRadius: BorderRadius.circular(16),

          boxShadow: isActive
              ? const [
                  BoxShadow(
                    color: AppColors.buttonShadowLight,
                    blurRadius: 20,
                    offset: Offset(0, 15),
                  ),
                  BoxShadow(
                    color: Color(0xB2435B82),
                    blurRadius: 0,
                    offset: Offset(0, 8),
                  ),
                ]
              : const [
                  // BoxShadow(
                  //   color: Color.fromARGB(21, 115, 110, 120),
                  //   blurRadius: 8,
                  //   offset: Offset(0, 3),
                  // ),
                ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.surfaceWhite : AppColors.secondary,
              size: 26,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.surfaceWhite : AppColors.secondary,
                fontSize: 14,
                fontFamily: AppFonts.readexPro,
                fontWeight: FontWeight.w700,
                height: 1.50,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
