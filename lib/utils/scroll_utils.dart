import 'package:flutter/material.dart';

class ScrollUtils {
  static void scrollToSection(
    ScrollController controller,
    GlobalKey key, {
    double offset = 0,
  }) {
    // Wait for the next frame to ensure the widget is fully rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _performScroll(controller, key, offset);
    });
  }

  static void _performScroll(
    ScrollController controller,
    GlobalKey key,
    double offset,
  ) {
    // Try multiple times if needed (sometimes widget tree needs time to render)
    _tryScroll(controller, key, offset, 0);
  }

  static void _tryScroll(
    ScrollController controller,
    GlobalKey key,
    double offset,
    int attempt,
  ) {
    if (attempt >= 3) return; // Max 3 attempts

    final context = key.currentContext;
    if (context == null) {
      // Retry after a delay if context is not ready
      Future.delayed(Duration(milliseconds: 100 * (attempt + 1)), () {
        _tryScroll(controller, key, offset, attempt + 1);
      });
      return;
    }

    if (!controller.hasClients) {
      Future.delayed(Duration(milliseconds: 100 * (attempt + 1)), () {
        _tryScroll(controller, key, offset, attempt + 1);
      });
      return;
    }

    final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) {
      Future.delayed(Duration(milliseconds: 100 * (attempt + 1)), () {
        _tryScroll(controller, key, offset, attempt + 1);
      });
      return;
    }

    // Calculate scroll position using RenderBox position
    _calculateAndScroll(controller, renderBox, context, offset);
  }

  static void _calculateAndScroll(
    ScrollController controller,
    RenderBox renderBox,
    BuildContext context,
    double offset,
  ) {
    // Get MediaQuery for screen dimensions
    final mediaQuery = MediaQuery.of(context);
    final appBarHeight = kToolbarHeight;
    final statusBarHeight = mediaQuery.padding.top;
    final topPadding = appBarHeight + statusBarHeight;

    // Get the widget's position in global screen coordinates
    final globalPosition = renderBox.localToGlobal(Offset.zero);

    // Get current scroll position
    final currentScroll = controller.position.pixels;

    // Calculate where the widget is in the scrollable content
    // When widget is at position Y on screen, and we've scrolled by currentScroll,
    // the widget's position in content = currentScroll + (Y - topPadding)
    // But we need to account for the fact that globalPosition.dy includes the app bar
    final widgetTopInContent = currentScroll + (globalPosition.dy - topPadding);

    // Target scroll position: scroll so widget appears at top (with offset)
    final targetScroll = widgetTopInContent + offset;

    // Clamp to valid scroll range
    final scrollPosition = targetScroll.clamp(
      0.0,
      controller.position.maxScrollExtent,
    );

    controller.animateTo(
      scrollPosition,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }
}
