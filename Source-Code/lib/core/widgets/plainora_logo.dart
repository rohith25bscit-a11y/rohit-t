import 'package:flutter/material.dart';
import '../theme/plainora_theme.dart';

/// Brand logo widget for Plainora.
class PlainoraLogo extends StatelessWidget {
  const PlainoraLogo({super.key, this.size = 40, this.showText = true});

  final double size;
  final bool showText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [PlainoraTheme.primaryBlue, PlainoraTheme.secondaryTeal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(size * 0.28),
          ),
          child: Icon(
            Icons.description_rounded,
            color: Colors.white,
            size: size * 0.58,
          ),
        ),
        if (showText) ...[
          const SizedBox(width: 10),
          Text(
            'Plainora',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
          ),
        ],
      ],
    );
  }
}
