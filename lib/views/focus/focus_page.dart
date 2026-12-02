import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/focus_controller.dart';
import 'package:ticked/models/task_model.dart';
import 'package:ticked/widgets/app_bar.dart';
import 'package:ticked/widgets/category_pill.dart';
import 'package:ticked/widgets/focus_task_picker_sheet.dart';

class FocusScreen extends StatelessWidget {
  FocusScreen({super.key});

  final FocusController controller = Get.find<FocusController>();

  void _openTaskPicker() {
    if (!controller.canChangeSelection) return;
    Get.bottomSheet(
      FocusTaskPickerSheet(),
      isScrollControlled: true,
      ignoreSafeArea: false,
    );
  }

  Widget _buildCurrentTaskCard() {
    return Obx(() {
      final Task? task = controller.selectedTask.value;
      final bool isSelectable = controller.canChangeSelection;

      return InkWell(
        onTap: isSelectable ? _openTaskPicker : null,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.whiteCards,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CURRENT TASK',
                      style: GoogleFonts.figtree(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.7,
                        color: AppColors.mutedText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      task != null ? task.name : 'No pending tasks',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.figtree(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: task != null
                            ? AppColors.darkNavyText
                            : AppColors.lightNavyText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (task != null)
                      categoryPill(task.category)
                    else
                      Text(
                        'Tap to add or select a task',
                        style: GoogleFonts.figtree(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.mutedText,
                        ),
                      ),
                  ],
                ),
              ),
              AnimatedOpacity(
                opacity: isSelectable ? 1.0 : 0.35,
                duration: const Duration(milliseconds: 200),
                child: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 26,
                  color: AppColors.lightNavyText,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTimerRing() {
    return Obx(() {
      final double progress = controller.progress;
      final String formattedTime = controller.formattedTime;
      final bool isRunning = controller.isRunning.value;
      final bool hasStarted = controller.hasStarted.value;
      final String statusLabel = isRunning
          ? 'Focusing'
          : hasStarted
          ? 'Paused'
          : 'Focus session';

      return SizedBox(
        width: 224,
        height: 224,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(end: progress),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          builder: (context, animatedProgress, child) {
            return CustomPaint(
              painter: _FocusRingPainter(
                progress: animatedProgress,
                trackColor: AppColors.paleLavender,
                progressColor: AppColors.primaryPurple,
                strokeWidth: 13,
              ),
              child: child,
            );
          },
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formattedTime,
                  style: GoogleFonts.figtree(
                    fontSize: 48,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkNavyText,
                    height: 1.25,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  statusLabel,
                  style: GoogleFonts.figtree(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.mutedText,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildDurationSelector() {
    return Obx(() {
      final int selectedMinutes = controller.selectedDurationMinutes.value;
      final bool isSelectable = controller.canChangeSelection;

      return Row(
        spacing: 12,
        children: FocusController.durationOptions.map((minutes) {
          final bool isSelected = minutes == selectedMinutes;
          return Expanded(
            child: AnimatedOpacity(
              opacity: isSelectable || isSelected ? 1.0 : 0.5,
              duration: const Duration(milliseconds: 200),
              child: InkWell(
                onTap: isSelectable
                    ? () => controller.selectDuration(minutes: minutes)
                    : null,
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.paleLavender
                        : AppColors.whiteCards,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: isSelected
                        ? null
                        : const [
                            BoxShadow(
                              color: AppColors.cardShadow,
                              blurRadius: 12,
                              offset: Offset(0, 4),
                            ),
                          ],
                  ),
                  child: Center(
                    child: Text(
                      '$minutes min',
                      style: GoogleFonts.figtree(
                        fontSize: 15,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? AppColors.textPurple
                            : AppColors.lightNavyText,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }

  Widget _buildPrimaryActionButton() {
    return Obx(() {
      final bool isRunning = controller.isRunning.value;
      final String label = controller.primaryButtonLabel;

      return InkWell(
        onTap: controller.toggleTimer,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            color: AppColors.primaryPurple,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Icon(
                  isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: AppColors.whiteCards,
                  size: 24,
                ),
                Text(
                  label,
                  style: GoogleFonts.figtree(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.whiteCards,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildResetButton() {
    return InkWell(
      onTap: controller.resetTimer,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          'Reset timer',
          style: GoogleFonts.figtree(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.mutedText,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    const SizedBox(height: 13),
                    const MyAppBar(),
                    const SizedBox(height: 16),
                    _buildCurrentTaskCard(),
                    const Spacer(),
                    const SizedBox(height: 18),
                    _buildTimerRing(),
                    const SizedBox(height: 28),
                    _buildDurationSelector(),
                    const SizedBox(height: 20),
                    _buildPrimaryActionButton(),
                    const SizedBox(height: 8),
                    _buildResetButton(),
                    const Spacer(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FocusRingPainter extends CustomPainter {
  const _FocusRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final Paint trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    final Paint progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final Rect arcRect = Rect.fromCircle(center: center, radius: radius);
    const double startAngle = -math.pi / 2;
    final double sweepAngle = 2 * math.pi * progress.clamp(0.0, 1.0);

    canvas.drawArc(arcRect, startAngle, sweepAngle, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _FocusRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
