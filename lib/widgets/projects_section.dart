import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../controllers/portfolio_controller.dart';
import '../models/project_model.dart';
import 'project_detail_dialog.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PortfolioController>();
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: isMobile ? 60 : 100,
      ),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topLeft,
          radius: 1.8,
          colors: [
            const Color(0xFF0A0A0A), // Deep black
            const Color(0xFF000000), // Pure black
            const Color(0xFF050505), // Very dark gray
            const Color(0xFF0F0F0F), // Dark gray
            const Color(0xFF0A0A0A), // Deep black
          ],
          stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header Text
          Text(
            'Explore our latest creations',
            style: TextStyle(
              fontSize: isMobile ? 18 : 24,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
          ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
          SizedBox(height: isMobile ? 40 : 60),
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF3A3A3A)),
              );
            }

            return SizedBox(
              height: isMobile ? 600 : 700,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: controller.projects.length,
                itemBuilder: (context, index) {
                  final project = controller.projects[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 32, top: 32),
                    child: _ProjectCard(project: project, index: index)
                        .animate()
                        .fadeIn(duration: 600.ms, delay: (index * 150).ms)
                        .slideX(
                          begin: 0.3,
                          end: 0,
                          duration: 600.ms,
                          delay: (index * 150).ms,
                        ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final ProjectModel project;
  final int index;

  const _ProjectCard({required this.project, required this.index});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  // Get different black shades for each card
  Color _getButtonColor() {
    final colors = [
      const Color(0xFF3A3A3A), // Medium gray
      const Color(0xFF2A2A2A), // Dark gray
      const Color(0xFF4A4A4A), // Light gray
      const Color(0xFF3A3A3A), // Medium gray
      const Color(0xFF2A2A2A), // Dark gray
    ];
    return colors[widget.index % colors.length];
  }

  void _showProjectDetail() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.8),
      builder: (context) => ProjectDetailDialog(project: widget.project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = _getButtonColor();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()
          ..scale(_isHovered ? 1.03 : 1.0)
          ..translate(0.0, _isHovered ? -10.0 : 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card with image and button (clickable)
            GestureDetector(
              onTap: _showProjectDetail,
              child: Container(
                width: 380,
                height: 480,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withOpacity(_isHovered ? 0.15 : 0.05),
                    width: _isHovered ? 1.5 : 1,
                  ),
                  boxShadow: [
                    // Inner depth
                    BoxShadow(
                      color: Colors.black.withOpacity(0.8),
                      blurRadius: 20,
                      spreadRadius: -5,
                    ),
                    // Outer glow
                    BoxShadow(
                      color: Colors.white.withOpacity(_isHovered ? 0.18 : 0.1),
                      blurRadius: _isHovered ? 30 : 20,
                      spreadRadius: _isHovered ? 5 : 2,
                    ),
                    // Depth shadow
                    BoxShadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                      spreadRadius: -3,
                    ),
                    // Base shadow
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      // Image
                      Positioned.fill(
                        child: widget.project.imageUrl.isNotEmpty
                            ? Image.network(
                                widget.project.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          const Color(0xFF1A1A1A).withOpacity(0.8),
                                          const Color(0xFF0A0A0A).withOpacity(0.6),
                                        ],
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.image_not_supported_rounded,
                                      size: 80,
                                      color: AppColors.textTertiary,
                                    ),
                                  );
                                },
                              )
                            : Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      const Color(0xFF1A1A1A).withOpacity(0.8),
                                      const Color(0xFF0A0A0A).withOpacity(0.6),
                                    ],
                                  ),
                                ),
                                child: const Icon(
                                  Icons.image_rounded,
                                  size: 80,
                                  color: AppColors.textTertiary,
                                ),
                              ),
                      ),
                      // Professional gradient overlay
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.1),
                                Colors.black.withOpacity(0.3),
                                Colors.black.withOpacity(0.5),
                                Colors.black.withOpacity(0.75),
                              ],
                              stops: const [0.0, 0.4, 0.65, 0.85, 1.0],
                            ),
                          ),
                        ),
                      ),
                      // Button overlaid on bottom
                      Positioned(
                        bottom: 24,
                        left: 24,
                        right: 24,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                buttonColor,
                                buttonColor.withOpacity(0.9),
                                buttonColor.withOpacity(0.8),
                                buttonColor,
                              ],
                              stops: const [0.0, 0.4, 0.6, 1.0],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.25),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: _showProjectDetail,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'View case',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward_rounded, size: 18),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Text below card
            SizedBox(
              width: 380,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.project.category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textTertiary,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.project.title,
                    style: const TextStyle(
                      fontSize: 24,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
