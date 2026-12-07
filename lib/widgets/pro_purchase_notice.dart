import 'package:flutter/material.dart';

import '../services/payment_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// iOS uchun: Pro tarifini ilova tashqarisida olish haqida ma'lumot (havolasiz)
class ProPurchaseNotice extends StatelessWidget {
  const ProPurchaseNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.workspace_premium_rounded, color: AppColors.gold, size: 20),
              const SizedBox(width: 8),
              Text('Miila Pro tarifi', style: AppTextStyles.bodyMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Pro tarifini Porla platformasi yoki Telegram bot orqali olishingiz mumkin.',
            style: AppTextStyles.body,
          ),
          const SizedBox(height: 6),
          Text('Telegram bot: $kProBotUsername', style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
