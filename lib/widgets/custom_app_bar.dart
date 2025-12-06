import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../utils/scroll_utils.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ScrollController scrollController;
  final GlobalKey aboutKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey experienceKey;
  final GlobalKey contactKey;

  const CustomAppBar({
    super.key,
    required this.scrollController,
    required this.aboutKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.experienceKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 5,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Portfolio',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 22,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          _NavButton(
            label: 'About',
            onPressed: () => ScrollUtils.scrollToSection(
              scrollController,
              aboutKey,
              offset: -100,
            ),
          ),
          _NavButton(
            label: 'Skills',
            onPressed: () => ScrollUtils.scrollToSection(
              scrollController,
              skillsKey,
              offset: -100,
            ),
          ),
          _NavButton(
            label: 'Projects',
            onPressed: () => ScrollUtils.scrollToSection(
              scrollController,
              projectsKey,
              offset: -100,
            ),
          ),
          _NavButton(
            label: 'Experience',
            onPressed: () => ScrollUtils.scrollToSection(
              scrollController,
              experienceKey,
              offset: -100,
            ),
          ),
          _NavButton(
            label: 'Contact',
            onPressed: () => ScrollUtils.scrollToSection(
              scrollController,
              contactKey,
              offset: -100,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _NavButton({
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

