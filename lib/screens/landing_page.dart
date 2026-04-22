import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';
import '../widgets/neon_logo.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Hero Section
                const SizedBox(height: 20),
                const NeonLogo(size: 64, showSubtitle: true),
                const SizedBox(height: 32),
                
                Text(
                  'Conecta, explora y crece con tu pareja. Con respeto, confianza y diversión.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textSecondary,
                        height: 1.4,
                      ),
                ),
                const SizedBox(height: 48),

                // CTA Buttons
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => context.push('/register'),
                    child: const Text('Crear Cuenta'),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.push('/login'),
                    child: const Text('Iniciar Sesión'),
                  ),
                ),
                const SizedBox(height: 48),

                // Features
                _buildFeatureCard(
                  icon: LucideIcons.target,
                  iconColor: AppTheme.purple400,
                  title: 'Retos en Pareja',
                  desc: 'Actividades personalizadas para conectar',
                ),
                const SizedBox(height: 12),
                _buildFeatureCard(
                  icon: LucideIcons.calendarDays,
                  iconColor: const Color(0xFFd94b68), // teal-400
                  title: 'Calendario Íntimo',
                  desc: 'Planifica momentos especiales juntos',
                ),
                const SizedBox(height: 12),
                _buildFeatureCard(
                  icon: LucideIcons.lock,
                  iconColor: const Color(0xFFffa726), // amber-400
                  title: 'Privacidad Total',
                  desc: 'Cifrado, modo discreto y control total',
                ),
                const SizedBox(height: 12),
                _buildFeatureCard(
                  icon: LucideIcons.messageCircle,
                  iconColor: const Color(0xFFff7a59), // rose-400
                  title: 'Consentimiento',
                  desc: 'Todo se propone, nada se impone',
                ),
                const SizedBox(height: 48),

                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(LucideIcons.lock, size: 14, color: AppTheme.textMuted),
                    const SizedBox(width: 6),
                    Text(
                      'Cifrado de extremo a extremo · GDPR compliant',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textMuted,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String desc,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xBF410F1E), // bg-card
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x26FF7A59)), // border-subtle
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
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
