import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_data.dart';
import '../utils/scroll_utils.dart';

class HeroSection extends StatelessWidget {
  final ScrollController scrollController;
  final GlobalKey contactKey;
  final GlobalKey projectsKey;

  const HeroSection({
    super.key,
    required this.scrollController,
    required this.contactKey,
    required this.projectsKey,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 60,
      ),
      decoration: BoxDecoration(gradient: AppColors.heroGradient),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting Text
          Text(
                AppStrings.heroGreeting,
                style: TextStyle(
                  fontSize: isMobile ? 16 : 20,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              )
              .animate()
              .fadeIn(duration: 500.ms, curve: Curves.easeOut)
              .slideX(begin: -0.2, end: 0),
          SizedBox(height: isMobile ? 8 : 12),
          // Name with gradient effect
          ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                    ),
                child: Text(
                  AppData.name,
                  style: TextStyle(
                    fontSize: isMobile ? 40 : 64,
                    fontWeight: FontWeight.w900,
                    height: 1.1,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 200.ms)
              .slideX(begin: -0.3, end: 0, duration: 600.ms, delay: 200.ms),
          SizedBox(height: isMobile ? 6 : 10),
          // Title
          Text(
                AppData.title,
                style: TextStyle(
                  fontSize: isMobile ? 28 : 40,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 400.ms)
              .slideX(begin: -0.3, end: 0, duration: 600.ms, delay: 400.ms),
          SizedBox(height: isMobile ? 12 : 16),
          // Subtitle
          Container(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Text(
                  AppStrings.heroSubtitle,
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    color: AppColors.textSecondary,
                    height: 1.7,
                    letterSpacing: 0.3,
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 600.ms, delay: 600.ms)
              .slideY(begin: 0.2, end: 0, duration: 600.ms, delay: 600.ms),
          SizedBox(height: isMobile ? 20 : 28),
          // Action Buttons
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _ActionButton(
                    label: 'Get In Touch',
                    icon: Icons.email_rounded,
                    isPrimary: true,
                    onPressed: () => ScrollUtils.scrollToSection(
                      scrollController,
                      contactKey,
                      offset: -80,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 800.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                    duration: 600.ms,
                    delay: 800.ms,
                  ),
              _ActionButton(
                    label: 'View Projects',
                    icon: Icons.work_outline_rounded,
                    isPrimary: false,
                    onPressed: () => ScrollUtils.scrollToSection(
                      scrollController,
                      projectsKey,
                      offset: -80,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 900.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                    duration: 600.ms,
                    delay: 900.ms,
                  ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isPrimary;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.isPrimary,
    required this.onPressed,
  });

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
        child: widget.isPrimary
            ? Container(
                decoration: BoxDecoration(
                  gradient: AppColors.buttonGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(_isHovered ? 0.25 : 0.15),
                      blurRadius: _isHovered ? 12 : 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: widget.onPressed,
                  icon: Icon(widget.icon, size: 20),
                  label: Text(
                    widget.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: AppColors.textPrimary,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                ),
              )
            : OutlinedButton.icon(
                onPressed: widget.onPressed,
                icon: Icon(widget.icon, size: 20),
                label: Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textPrimary,
                  side: BorderSide(
                    color: AppColors.textPrimary.withOpacity(0.8),
                    width: 1.5,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
      ),
    );
  }
}
