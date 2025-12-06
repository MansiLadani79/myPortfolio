import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../controllers/portfolio_controller.dart';
import '../models/skill_model.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PortfolioController>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 60,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.background,
            const Color(0xFF050505),
            AppColors.background,
            const Color(0xFF0A0A0A),
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title with elegant gradient
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFFFFF), // Pure white
                Color(0xFFF5F5F5), // Off-white
                Color(0xFFE0E0E0), // Light gray
                Color(0xFFD0D0D0), // Medium gray
              ],
              stops: [0.0, 0.3, 0.7, 1.0],
            ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
            child: Text(
              AppStrings.skillsTitle.toUpperCase(),
              style: TextStyle(
                fontSize: isMobile ? 32 : 56,
                fontWeight: FontWeight.w900,
                height: 1.0,
                color: Colors.white,
                letterSpacing: 4,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'PROFICIENCY & EXPERTISE',
            style: TextStyle(
              fontSize: isMobile ? 11 : 12,
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w600,
              letterSpacing: 4,
            ),
          ),
          SizedBox(height: isMobile ? 32 : 48),
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF3A3A3A)),
              );
            }

            // Show all skills in a single horizontal container with gradient border
            return _SkillsContainer(
              skills: controller.skills,
              isMobile: isMobile,
            );
          }),
        ],
      ),
    );
  }
}

class _SkillsContainer extends StatelessWidget {
  final List<SkillModel> skills;
  final bool isMobile;

  const _SkillsContainer({required this.skills, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 40,
            vertical: isMobile ? 32 : 48,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                const Color(0xFF2A2A2A), // Dark gray left
                const Color(0xFF1A1A1A), // Darker gray center
                const Color(0xFF3A3A3A), // Medium gray right
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.15),
                blurRadius: 25,
                spreadRadius: 3,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Container(
            margin: const EdgeInsets.all(1.5), // Creates the border effect
            decoration: BoxDecoration(
              color: const Color(0xFF0A0A0A), // Very dark black background
              borderRadius: BorderRadius.circular(18.5),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 32,
              vertical: isMobile ? 24 : 32,
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: isMobile ? 16 : 24,
              runSpacing: isMobile ? 16 : 20,
              children: skills.asMap().entries.map((entry) {
                final index = entry.key;
                final skill = entry.value;
                return _SkillLabel(skill: skill, delay: (index * 50).ms);
              }).toList(),
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.2, end: 0, duration: 600.ms);
  }
}

class _SkillLabel extends StatelessWidget {
  final SkillModel skill;
  final Duration delay;

  const _SkillLabel({required this.skill, required this.delay});

  @override
  Widget build(BuildContext context) {
    return Text(
          skill.name.toUpperCase(),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.95),
            letterSpacing: 1.5,
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms, delay: delay)
        .slideX(begin: 0.1, end: 0, duration: 400.ms, delay: delay);
  }
}
