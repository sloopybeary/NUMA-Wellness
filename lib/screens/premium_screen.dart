import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import '../widgets/gradient_background.dart';
import 'payment_screen.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  void _goToPayment(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const PaymentScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: AppTheme.gentleCurve,
            ),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.04),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: AppTheme.gentleCurve,
                ),
              ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      colors: AppColors.bgGradient(context),
      secondaryColors: AppColors.bgGradientAlt(context),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TopBar(onBack: () => Navigator.of(context).pop()),
                const SizedBox(height: 18),
                _HeroCard(onContinue: () => _goToPayment(context))
                    .animate()
                    .fadeIn(duration: const Duration(milliseconds: 450))
                    .slideY(begin: 0.04, end: 0),
                const SizedBox(height: 20),
                Text(
                  'What you unlock',
                  style: AppTypography.sectionHeadingC(context),
                ),
                const SizedBox(height: 12),
                const _FeatureCard(
                  icon: Icons.insights_rounded,
                  title: 'Advanced Mood Insights',
                  subtitle: 'See deeper patterns from your mood, sleep, and wellness activity.',
                  color: AppColors.softIndigo,
                ),
                const _FeatureCard(
                  icon: Icons.description_outlined,
                  title: 'Weekly Wellness Report',
                  subtitle: 'Review your progress in a calm, easy-to-read weekly summary.',
                  color: AppColors.sageGreen,
                ),
                const _FeatureCard(
                  icon: Icons.picture_as_pdf_outlined,
                  title: 'PDF Progress Export',
                  subtitle: 'Export your wellness summary for personal reflection or review.',
                  color: AppColors.orangeE2814d,
                ),
                const _FeatureCard(
                  icon: Icons.self_improvement_rounded,
                  title: 'Premium Guided Sessions',
                  subtitle: 'Unlock extra sessions for focus, sleep, stress relief, and recovery.',
                  color: AppColors.warmCoral,
                ),
                const SizedBox(height: 18),
                _NoteCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final VoidCallback onBack;

  const _TopBar({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary(context).withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.arrow_back_rounded,
              color: AppColors.secondary(context),
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Text('NUMA Plus', style: AppTypography.sectionHeadingC(context)),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  final VoidCallback onContinue;

  const _HeroCard({required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(
          color: AppColors.amberFdb903.withValues(alpha: 0.35),
          width: 1,
        ),
        boxShadow: AppColors.cardShadow(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.amberFdb903.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.workspace_premium_rounded,
              color: AppColors.amberFdb903,
              size: 28,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Unlock deeper self-care with NUMA Plus',
            style: AppTypography.heroHeadingC(context).copyWith(fontSize: 28),
          ),
          const SizedBox(height: 8),
          Text(
            'Advanced insights, wellness reports, PDF export, and premium guided sessions for RM9.90/month.',
            style: AppTypography.subtitleC(context),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'RM9.90',
                style: AppTypography.sectionHeadingC(context).copyWith(
                  color: AppColors.softIndigo,
                  fontSize: 30,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('/ month', style: AppTypography.captionC(context)),
              ),
            ],
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: onContinue,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.softIndigo,
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              ),
              child: Center(
                child: Text(
                  'Continue to Payment',
                  style: AppTypography.buttonText(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(
          color: AppColors.dividerColor(context),
          width: 0.8,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.uiLabelC(context).copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: AppTypography.captionC(context)),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: const Duration(milliseconds: 350));
  }
}

class _NoteCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.sageGreen.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.sageGreen.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.favorite_border_rounded,
            color: AppColors.sageGreen,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Core wellness tools such as mood check-in, journal, breathing, and safety support remain free.',
              style: AppTypography.captionC(context),
            ),
          ),
        ],
      ),
    );
  }
}
