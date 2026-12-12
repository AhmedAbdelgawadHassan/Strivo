import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:strivo/core/utils/app_assets.dart';
import 'package:strivo/core/utils/app_colors.dart';
import 'package:strivo/core/utils/app_sizes.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const Color selectedColor = AppColors.primaryColor;
  static const Color backgroundColor = AppColors.backgroundColor;
  static const int aiCoachIndex = 2;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Navigation Bar Background
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 75,
              color: backgroundColor,
              child: Row(
                children: [
                  _navItem(icon: Icons.home, label: 'Home', index: 0),
                  _navItem(icon: Icons.fitness_center, label: 'Worksout', index: 1),
                  Spacer(),// AicoachButton place 
                  _navItem(icon: Icons.apple, label: 'Nutrition', index: 3),
                  _navItem(icon: Icons.person, label: 'Profile', index: 4),
                ],
              ),
            ),
          ),
      
          // AI Coach item
          Positioned(
            bottom: 20,
            child: _aiCoachItem(),
          ),
        ],
      ),
    );
  }

  Widget _aiCoachItem() {
    final isSelected = currentIndex == aiCoachIndex;

    return GestureDetector(
      onTap: () => onTap(aiCoachIndex),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF252525),
          border: Border.all(
            color: isSelected ? selectedColor : const Color(0xFF303030),
            width: 3,
          ),
        ),
        padding: const EdgeInsets.all(2),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [AppColors.primaryColor, AppColors.secondaryColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SvgPicture.asset(Assets.images.aiCoach, width: 50, height: 50),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;
    final color = isSelected ? selectedColor : Colors.grey;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
           Gap(5.h),
            Text(label,style: TextStyle(fontSize: AppSizes.font14,color:isSelected?AppColors.primaryColor: AppColors.secondaryTextColor,),)
          ],
        ),
      ),
    );
  }
}