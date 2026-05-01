import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

enum CardBrand { visa, mastercard }

class CreditCardWidget extends StatelessWidget {
  final CardBrand brand;
  final String cardNumberLast4;
  final String balance;
  final String validThru;
  final String cardHolder;
  final List<Color> gradientColors;
  final bool isCompact;
  final bool hasArrow;

  const CreditCardWidget({
    super.key,
    required this.brand,
    required this.cardNumberLast4,
    required this.balance,
    required this.validThru,
    required this.cardHolder,
    this.gradientColors = const [AppColors.textWhite, Color(0xFFDCDCE8)],
    this.isCompact = false,
    this.hasArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    // Determine text colors based on background brightness (approximation)
    final bool isDarkGradient = gradientColors.first.computeLuminance() < 0.5;
    final Color textColor = isDarkGradient ? AppColors.textWhite : AppColors.background;
    final Color secondaryTextColor = textColor.withOpacity(0.6);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompact ? 20.0 : 24.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBrandLogo(),
              if (hasArrow)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: textColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(LucideIcons.arrowUpRight, color: textColor, size: 20),
                )
              else if (isCompact)
                Text(
                  'Debit Card',
                  style: TextStyle(color: textColor, fontSize: 12),
                )
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '**** **** **** $cardNumberLast4',
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
          if (!isCompact) ...[
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '\$$balance',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cardHolder,
                      style: TextStyle(
                        color: secondaryTextColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Valid Thru',
                      style: TextStyle(
                        color: secondaryTextColor,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      validThru,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBrandLogo() {
    if (brand == CardBrand.mastercard) {
      return SizedBox(
        width: 40,
        height: 24,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.8),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 16,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.8),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return const Text(
        'VISA',
        style: TextStyle(
          color: Colors.blueAccent,
          fontSize: 24,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          letterSpacing: 1,
        ),
      );
    }
  }
}
