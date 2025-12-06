import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_colors.dart';
import '../models/project_model.dart';

class ProjectDetailDialog extends StatefulWidget {
  final ProjectModel project;

  const ProjectDetailDialog({super.key, required this.project});

  @override
  State<ProjectDetailDialog> createState() => _ProjectDetailDialogState();
}

class _ProjectDetailDialogState extends State<ProjectDetailDialog> {
  int _currentScreenshotIndex = 0;
  bool _showScreenshots = false;

  Future<void> _launchUrl(String? url) async {
    if (url != null && url.isNotEmpty) {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final screenshots = widget.project.screenshots.isNotEmpty
        ? widget.project.screenshots
        : [widget.project.imageUrl];

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 40 : 60,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 15,
              spreadRadius: 3,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with close button
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.project.title.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 24,
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.project.category.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textTertiary,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_showScreenshots)
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _showScreenshots = false;
                        });
                      },
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.textPrimary,
                        size: 24,
                      ),
                      tooltip: 'Back to Details',
                    ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.textPrimary,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            // Scrollable content
            Flexible(
              child: _showScreenshots
                  ? _buildScreenshotsView(screenshots, isMobile)
                  : _buildProjectContentView(screenshots, isMobile),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectContentView(List<String> screenshots, bool isMobile) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main project image in mobile frame
          // Screenshots preview button
          if (screenshots.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF1A1A1A).withOpacity(0.5),
                    const Color(0xFF2A2A2A).withOpacity(0.3),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.border,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.phone_android_rounded,
                      color: AppColors.textPrimary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'VIEW SCREENSHOTS',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textTertiary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${screenshots.length} App Screenshots Available',
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _showScreenshots = true;
                      });
                    },
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        color: AppColors.textPrimary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
          // Description
          if (widget.project.detailedDescription != null) ...[
            Text(
              'ABOUT PROJECT',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textTertiary,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.project.detailedDescription!,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.7,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 32),
          ],
          // Features
          if (widget.project.features.isNotEmpty) ...[
            Text(
              'KEY FEATURES',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textTertiary,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 16),
            ...widget.project.features.map((feature) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.textSecondary,
                          height: 1.6,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 32),
          ],
          // Technologies
          Text(
            'TECHNOLOGIES',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: widget.project.technologies.map((tech) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  tech,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),
          // Action buttons
          Row(
            children: [
              if (widget.project.githubUrl != null &&
                  widget.project.githubUrl!.isNotEmpty)
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchUrl(widget.project.githubUrl),
                    icon: const Icon(Icons.code_rounded, size: 20),
                    label: const Text('View Code'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cardBackground,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(
                          color: AppColors.primary,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              if (widget.project.liveUrl != null &&
                  widget.project.liveUrl!.isNotEmpty) ...[
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchUrl(widget.project.liveUrl),
                    icon: const Icon(Icons.launch_rounded, size: 20),
                    label: const Text('View Live'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScreenshotsView(List<String> screenshots, bool isMobile) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'APP SCREENSHOTS',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          // Text(
          //   '${screenshots.length} Screenshots',
          //   style: const TextStyle(
          //     fontSize: 18,
          //     color: AppColors.textPrimary,
          //     fontWeight: FontWeight.w600,
          //   ),
          // ),
          const SizedBox(height: 24),
          // Horizontal scrollable screenshots with phone frames
          SizedBox(
            height: isMobile ? 320 : 380,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: screenshots.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: index == screenshots.length - 1 ? 20 : 32,
                    left: index == 0 ? 0 : 0,
                  ),
                  child: _PhoneFrameScreenshot(
                    screenshotUrl: screenshots[index],
                    index: index,
                    isActive: _currentScreenshotIndex == index,
                    onTap: () {
                      setState(() {
                        _currentScreenshotIndex = index;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          // Screenshot indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              screenshots.length,
              (index) => GestureDetector(
                onTap: () {
                  setState(() {
                    _currentScreenshotIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentScreenshotIndex == index ? 32 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    gradient: _currentScreenshotIndex == index
                        ? AppColors.primaryGradient
                        : null,
                    color: _currentScreenshotIndex == index
                        ? null
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: _currentScreenshotIndex == index
                        ? [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.15),
                              blurRadius: 4,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhoneFrameScreenshot extends StatefulWidget {
  final String screenshotUrl;
  final int index;
  final bool isActive;
  final VoidCallback onTap;

  const _PhoneFrameScreenshot({
    required this.screenshotUrl,
    required this.index,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_PhoneFrameScreenshot> createState() => _PhoneFrameScreenshotState();
}

class _PhoneFrameScreenshotState extends State<_PhoneFrameScreenshot> {
  bool _isHovered = false;

  // Get black gradient colors based on index
  List<Color> _getGradientColors() {
    final gradients = [
      [const Color(0xFF2A2A2A), const Color(0xFF3A3A3A)], // Dark gray to medium gray
      [const Color(0xFF1A1A1A), const Color(0xFF2A2A2A)], // Charcoal to dark gray
      [const Color(0xFF3A3A3A), const Color(0xFF4A4A4A)], // Medium gray to light gray
      [const Color(0xFF2A2A2A), const Color(0xFF3A3A3A)], // Dark gray to medium gray
      [const Color(0xFF1A1A1A), const Color(0xFF3A3A3A)], // Charcoal to medium gray
    ];
    return gradients[widget.index % gradients.length];
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = _getGradientColors();
    final isMobile = MediaQuery.of(context).size.width < 600;
    final phoneWidth = isMobile ? 140.0 : 180.0;
    final phoneHeight = isMobile ? 280.0 : 300.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: phoneWidth,
          height: phoneHeight,
          transform: Matrix4.identity()
            ..scale(_isHovered ? 1.05 : 1.0)
            ..translate(0.0, _isHovered ? -6.0 : 0.0),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer glow effect
              Container(
                width: phoneWidth + 12,
                height: phoneHeight + 12,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      gradientColors[0].withOpacity(
                        widget.isActive ? 0.35 : 0.15,
                      ),
                      gradientColors[1].withOpacity(0.0),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
              ),
              // Phone frame
              Container(
                width: phoneWidth,
                height: phoneHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: gradientColors[0],
                    width: widget.isActive ? 3.5 : 2.5,
                  ),
                  boxShadow: [
                    // Outer glow
                    BoxShadow(
                      color: gradientColors[0].withOpacity(
                        widget.isActive ? 0.25 : 0.15,
                      ),
                      blurRadius: widget.isActive ? 12 : 8,
                      spreadRadius: widget.isActive ? 2 : 1,
                    ),
                    // Inner glow
                    BoxShadow(
                      color: gradientColors[1].withOpacity(0.12),
                      blurRadius: 8,
                      spreadRadius: -1,
                    ),
                    // Base shadow
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Stack(
                    children: [
                      // Screenshot image
                      Positioned.fill(
                        child: Image.network(
                          widget.screenshotUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    gradientColors[0].withOpacity(0.3),
                                    gradientColors[1].withOpacity(0.1),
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
                        ),
                      ),
                      // Status bar overlay (top)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 24,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0.25),
                                Colors.transparent,
                              ],
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '9:41',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.white.withOpacity(0.95),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.signal_cellular_4_bar,
                                      size: 12,
                                      color: Colors.white.withOpacity(0.95),
                                    ),
                                    const SizedBox(width: 3),
                                    Icon(
                                      Icons.wifi,
                                      size: 12,
                                      color: Colors.white.withOpacity(0.95),
                                    ),
                                    const SizedBox(width: 3),
                                    Icon(
                                      Icons.battery_full,
                                      size: 12,
                                      color: Colors.white.withOpacity(0.95),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Bottom notch/home indicator
                      Positioned(
                        bottom: 6,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            width: 80,
                            height: 3,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
