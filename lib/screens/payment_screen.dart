import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../services/user_preferences_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import '../widgets/gradient_background.dart';
import 'insights_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'E-Wallet';
  bool _isProcessing = false;

  Future<void> _pay() async {
    if (_isProcessing) return;

    setState(() => _isProcessing = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    await UserPreferencesService().activateNumaPlus();

    if (!mounted) return;
    setState(() => _isProcessing = false);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: AppColors.sageGreen,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text('Payment Successful', style: AppTypography.uiLabelC(context)),
          ],
        ),
        content: Text(
          'NUMA Plus is now active. You can access Advanced Insights.',
          style: AppTypography.captionC(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'Continue',
              style: AppTypography.buttonText(color: AppColors.softIndigo),
            ),
          ),
        ],
      ),
    );

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const InsightsScreen()),
      (route) => route.isFirst,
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
                _buildTopBar(context),
                const SizedBox(height: 22),
                _buildSummaryCard(context)
                    .animate()
                    .fadeIn(duration: const Duration(milliseconds: 450))
                    .slideY(begin: 0.04, end: 0),
                const SizedBox(height: 22),
                Text('Payment Method', style: AppTypography.sectionHeadingC(context)),
                const SizedBox(height: 12),
                _paymentMethodTile(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'E-Wallet',
                  subtitle: 'Touch n Go, GrabPay, or other wallet simulation',
                ),
                _paymentMethodTile(
                  icon: Icons.credit_card_rounded,
                  title: 'Card',
                  subtitle: 'Debit or credit card simulation',
                ),
                _paymentMethodTile(
                  icon: Icons.account_balance_rounded,
                  title: 'Online Banking',
                  subtitle: 'FPX-style banking simulation',
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: _pay,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: AppColors.softIndigo,
                      borderRadius: BorderRadius.circular(AppTheme.radiusButton),
                      boxShadow: AppColors.cardShadow(context),
                    ),
                    child: Center(
                      child: _isProcessing
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              'Pay RM9.90',
                              style: AppTypography.buttonText(color: Colors.white),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    'Demo payment only. No real payment will be charged.',
                    style: AppTypography.captionC(context),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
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
        Text('Payment', style: AppTypography.sectionHeadingC(context)),
      ],
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(
          color: AppColors.dividerColor(context),
          width: 0.8,
        ),
        boxShadow: AppColors.cardShadow(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.amberFdb903.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: AppColors.amberFdb903,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NUMA Plus Monthly',
                      style: AppTypography.uiLabelC(context).copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text('Advanced insights access', style: AppTypography.captionC(context)),
                  ],
                ),
              ),
              Text(
                'RM9.90',
                style: AppTypography.uiLabelC(context).copyWith(
                  color: AppColors.softIndigo,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(color: AppColors.dividerColor(context), height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              Text('Total', style: AppTypography.captionC(context)),
              const Spacer(),
              Text(
                'RM9.90',
                style: AppTypography.sectionHeadingC(context).copyWith(fontSize: 22),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _paymentMethodTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final selected = _selectedMethod == title;

    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = title),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.softIndigo.withValues(alpha: 0.08)
              : AppColors.card(context),
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          border: Border.all(
            color: selected
                ? AppColors.softIndigo.withValues(alpha: 0.7)
                : AppColors.dividerColor(context),
            width: selected ? 1.2 : 0.8,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? AppColors.softIndigo : AppColors.tertiary(context)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.uiLabelC(context)),
                  const SizedBox(height: 3),
                  Text(subtitle, style: AppTypography.captionC(context)),
                ],
              ),
            ),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? AppColors.softIndigo : AppColors.tertiary(context),
              size: 20,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: const Duration(milliseconds: 350));
  }
}
