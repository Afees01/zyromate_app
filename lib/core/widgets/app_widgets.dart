import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final BoxBorder? border;
  final double? elevation;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.borderRadius,
    this.border,
    this.elevation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? const EdgeInsets.all(16),
      margin: margin ?? EdgeInsets.zero,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.cardBackground,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        border: border,
        boxShadow: elevation != null && elevation! > 0
            ? [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.1),
                  blurRadius: elevation!,
                  offset: Offset(0, elevation! / 2),
                ),
              ]
            : null,
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: card,
      );
    }

    return card;
  }
}

class StatusBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const StatusBadge({
    super.key,
    required this.text,
    required this.backgroundColor,
    this.textColor = AppColors.textWhite,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  });

  factory StatusBadge.success({required String text}) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.success,
    );
  }

  factory StatusBadge.error({required String text}) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.error,
    );
  }

  factory StatusBadge.warning({required String text}) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.warning,
    );
  }

  factory StatusBadge.info({required String text}) {
    return StatusBadge(
      text: text,
      backgroundColor: AppColors.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class ActivityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? time;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ActivityCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.time,
    this.leading,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.caption,
                ),
                if (time != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    time!,
                    style: AppTextStyles.overline,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 12),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const QuickTile({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [
                    Color(0xFF052E2B),
                    Color(0xFF0F6F52),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          color: isSelected ? null : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatusPipeline extends StatelessWidget {
  final String status;
  const StatusPipeline({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color finalColor;
    IconData finalIcon;
    String finalLabel;

    switch (status.toLowerCase()) {
      case "approved":
        finalColor = const Color(0xFF0F3D2E);
        finalIcon = Icons.check_circle;
        finalLabel = "Approved";
        break;
      case "rejected":
        finalColor = Colors.red;
        finalIcon = Icons.cancel;
        finalLabel = "Rejected";
        break;
      default:
        finalColor = const Color(0xFFF0B429);
        finalIcon = Icons.pause_circle_filled;
        finalLabel = "Pending";
    }

    return Row(
      children: [
        // Create
        _pipeStep(
          icon: Icons.check_circle,
          label: "Create",
          color: const Color(0xFF0F3D2E),
        ),

        _dashedLine(),

        // Review
        _pipeStep(
          icon: Icons.check_circle,
          label: "Review",
          color: const Color(0xFF0F3D2E),
        ),

        _dashedLine(),

        // Final status
        _pipeStep(
          icon: finalIcon,
          label: finalLabel,
          color: finalColor,
        ),
      ],
    );
  }

  Widget _pipeStep({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 3),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _dashedLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: List.generate(
          3,
          (_) => Container(
            width: 4,
            height: 1.5,
            margin: const EdgeInsets.symmetric(horizontal: 1),
            color: Colors.grey.shade400,
          ),
        ),
      ),
    );
  }
}


class LeaveCard extends StatelessWidget {
  final Map<String, dynamic> leave;
  const LeaveCard({super.key, required this.leave});

  @override
  Widget build(BuildContext context) {
    final status = leave["status"] ?? "Pending";

    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mode
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                leave["mode"] ?? "Full Day Application",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                ),
              ),
              if (status == "Pending")
                Icon(Icons.delete_outline,
                    size: 18, color: Colors.grey.shade400),
            ],
          ),

          const SizedBox(height: 2),

          // Date
          Text(
            leave["date"] ?? "-",
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 2),

          // Leave type (orange/colored)
          Text(
            leave["type"] ?? "Casual",
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFFE07B2A),
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 10),

          // Status pipeline: Create → Review → Status
          StatusPipeline(status: status),
        ],
      ),
    );
  }
}


class RouteRow extends StatelessWidget {
  final String name;
  final String markedIn;
  final String markedOut;

  const RouteRow({
    required this.name,
    required this.markedIn,
    required this.markedOut,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: SizedBox(
        height: 70,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar circle
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey.shade200,
              child: Icon(
                Icons.person_outline,
                size: 20,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(width: 12),

            // Name + activity
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    "$markedIn  |  $markedOut",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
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

class MonthPickerDialog extends StatelessWidget {
  final List<String> months;
  final String selected;

  const MonthPickerDialog({
    super.key,
    required this.months,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text("Select Month",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      content: SizedBox(
        width: double.minPositive,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: months.length,
          itemBuilder: (_, i) {
            final isSelected = months[i] == selected;
            return ListTile(
              dense: true,
              title: Text(months[i],
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color:
                        isSelected ? const Color(0xFF0F3D2E) : Colors.black87,
                  )),
              trailing: isSelected
                  ? const Icon(Icons.check, color: Color(0xFF0F3D2E), size: 18)
                  : null,
              onTap: () => Navigator.pop(context, months[i]),
            );
          },
        ),
      ),
    );
  }
}

class ActivityRow extends StatelessWidget {
  final String date;
  final String markIn;
  final String markOut;
  final IconData? icon;

  const ActivityRow({
    super.key,
    required this.date,
    required this.markIn,
    required this.markOut,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey.shade200,
            child: Icon(
              icon ?? Icons.person_outline,
              size: 20,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Marked in at $markIn  |  Marked out at $markOut",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AttendanceStatusCard extends StatelessWidget {
  final String heading;
  final String status;
  final Color statusColor;
  final bool isLiked;
  final VoidCallback? onLike;
  final Color? backgroundColor;

  const AttendanceStatusCard({
    super.key,
    required this.heading,
    required this.status,
    this.statusColor = AppColors.primary,
    this.isLiked = false,
    this.onLike,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: backgroundColor ?? AppColors.white,
      border: Border.all(color: AppColors.gray200),
      borderRadius: BorderRadius.circular(16),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  heading,
                  style: AppTextStyles.h6.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  status,
                  style: AppTextStyles.h5.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              color: isLiked ? AppColors.error : AppColors.primary,
            ),
            onPressed: onLike,
            tooltip: isLiked ? 'Unlike' : 'Like',
          ),
        ],
      ),
    );
  }
}

class TabContainer extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  const TabContainer({
    super.key,
    required this.children,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      ),
    );
  }
}
