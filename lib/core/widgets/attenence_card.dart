import 'package:flutter/material.dart';
import 'package:zyromate_app/core/theme/app_colors.dart';

class AttendanceCard extends StatelessWidget {
  final String leftTitle;
  final String leftSubtitle;
  final IconData buttonIcon;
  final String buttonLabel;
  final VoidCallback onButtonTap;
  final bool isLoading;

  const AttendanceCard({
    super.key,
    required this.leftTitle,
    required this.leftSubtitle,
    required this.buttonIcon,
    required this.buttonLabel,
    required this.onButtonTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF052E2B), // dark green (left)
            Color(0xFF0F6F52), // lighter green (right)
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(40), // pill shape
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    leftTitle,
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    leftSubtitle,
                    style: TextStyle(
                      color: AppColors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: isLoading ? null : onButtonTap,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: isLoading
                    ? const SizedBox(
                        width: 60,
                        child: Center(
                          child: SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF0F3D2E),
                            ),
                          ),
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(buttonIcon,
                              color: const Color(0xFF0F3D2E), size: 15),
                          const SizedBox(width: 5),
                          Text(
                            buttonLabel,
                            style: const TextStyle(
                              color: Color(0xFF0F3D2E),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
