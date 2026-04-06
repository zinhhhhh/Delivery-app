import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onActionTap;
  final Widget child;

  const InfoCard({
    super.key,
    required this.title,
    this.action,
    this.onActionTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (action != null)
              InkWell(
                onTap: onActionTap,
                child: Text(
                  action!,
                  style: const TextStyle(
                    color: accentColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: .4,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}