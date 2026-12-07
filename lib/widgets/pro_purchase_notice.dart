import 'package:flutter/material.dart';

import '../services/payment_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// iOS uchun: Pro tarifi haqida ma'lumot. Bosilganda modal ochiladi.
/// Modalda havola yo'q, faqat platforma va Telegram bot nomi ko'rsatiladi.
class ProPurchaseNotice extends StatelessWidget {
  const ProPurchaseNotice({super.key});

  void _showInfo(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.white,
        title: Text('Miila Pro tarifi', style: AppTextStyles.bodyMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pro tarifini Porla platformasi yoki Telegram bot orqali olishingiz mumkin.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 12),
            Text('Porla platformasi', style: AppTextStyles.bodyMedium),
            const SizedBox(height: 4),
            Text('Telegram bot: $kProBotUsername', style: AppTextStyles.bodyMedium),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Yopish'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showInfo(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded, color: AppColors.gold, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text('Miila Pro tarifi', style: AppTextStyles.bodyMedium)),
            const Icon(Icons.info_outline_rounded, color: AppColors.gold, size: 20),
          ],
        ),
      ),
    );
  }
}
