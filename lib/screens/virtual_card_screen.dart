import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';
import '../widgets/credit_card_widget.dart';

class VirtualCardScreen extends StatelessWidget {
  const VirtualCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App Bar Area
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(LucideIcons.chevronLeft, color: AppColors.textWhite, size: 24),
                ),
                const Text(
                  'May Bank',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(LucideIcons.barChart2, color: AppColors.textWhite.withOpacity(0), size: 24), // Placeholder for alignment
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text(
                        'Your Virtual\nCard (3)',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.cardSurface.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.accentDark.withOpacity(0.5)),
                        ),
                        child: const Row(
                          children: [
                            Icon(LucideIcons.activity, color: AppColors.accent, size: 16),
                            SizedBox(width: 6),
                            Text('Statistic', style: TextStyle(color: AppColors.textWhite, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Credit Cards',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'See All',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textWhite.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Stack of cards
                  // 1st Card - White (Compact)
                  const CreditCardWidget(
                    brand: CardBrand.visa,
                    cardNumberLast4: '3287',
                    balance: '',
                    validThru: '',
                    cardHolder: '',
                    isCompact: true,
                    hasArrow: true,
                    gradientColors: [Colors.white, Color(0xFFF0F0F5)],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // 2nd Card - Light Purple (Compact)
                  const CreditCardWidget(
                    brand: CardBrand.mastercard,
                    cardNumberLast4: '3923',
                    balance: '',
                    validThru: '',
                    cardHolder: '',
                    isCompact: true,
                    hasArrow: true,
                    gradientColors: [Color(0xFFE5D5F5), Color(0xFFD0C3EE)],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // 3rd Card - Active Blue (Expanded)
                  const CreditCardWidget(
                    brand: CardBrand.visa,
                    cardNumberLast4: '1990',
                    balance: '14,569.00',
                    validThru: '04/16',
                    cardHolder: 'Maicel Handray',
                    isCompact: false,
                    hasArrow: true,
                    gradientColors: [Color(0xFF86A8E7), Color(0xFF7F7FD5)],
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Add new Card button
                  Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.textWhite.withOpacity(0.5)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Add new Card +',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // padding for bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
