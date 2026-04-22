import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class NeonLogo extends StatelessWidget {
  final double size;
  final bool showSubtitle;
  final bool isDiscrete;

  const NeonLogo({
    super.key,
    this.size = 48,
    this.showSubtitle = true,
    this.isDiscrete = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isDiscrete) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                LucideIcons.book,
                size: size * 0.5,
                color: AppTheme.purple400,
              ),
              const SizedBox(width: 8),
              Text(
                'Mi Diario',
                style: GoogleFonts.outfit(
                  fontSize: size * 0.5,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.purple400,
                ),
              ),
            ],
          ),
          if (showSubtitle) ...[
            const SizedBox(height: 2),
            Padding(
              padding: EdgeInsets.only(left: size * 0.6),
              child: Text(
                'Tu camino, tu ritmo.',
                style: GoogleFonts.inter(
                  fontSize: size * 0.22,
                  color: AppTheme.textSecondary.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ]
        ],
      );
    }

    // Standard Neon Logo
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.purple500.withOpacity(0.6),
                    blurRadius: 6,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Icon(
                LucideIcons.heart,
                size: size * 0.5,
                color: AppTheme.purple500,
              ),
            ),
            SizedBox(width: size * 0.15),
            Text(
              'Apúntatelo',
              style: GoogleFonts.outfit(
                fontSize: size * 0.6,
                fontWeight: FontWeight.w600,
                color: AppTheme.purple300,
                letterSpacing: 0.02,
                shadows: [
                  BoxShadow(
                    color: AppTheme.purple300.withOpacity(0.4),
                    blurRadius: 10,
                  ),
                  BoxShadow(
                    color: AppTheme.purple500.withOpacity(0.2),
                    blurRadius: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
        if (showSubtitle) ...[
          const SizedBox(height: 2),
          Padding(
            padding: EdgeInsets.only(left: size * 0.8),
            child: Text(
              'Tu relación también se entrena.',
              style: GoogleFonts.inter(
                fontSize: size * 0.25,
                color: AppTheme.textSecondary.withOpacity(0.8),
                letterSpacing: 0.02,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ]
      ],
    );
  }
}
