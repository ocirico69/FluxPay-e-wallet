import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/background_wrapper.dart';
import '../widgets/custom_bottom_nav.dart';
import 'home_screen.dart';
import 'my_card_screen.dart';
import 'virtual_card_screen.dart';
import 'profile_screen.dart';

final bottomNavIndexProvider = StateProvider<int>((ref) => 2); // Default to Card (center icon)

class MainLayout extends ConsumerWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavIndexProvider);

    final screens = [
      const HomeScreen(),
      const VirtualCardScreen(), // Replaced Analytics placeholder with VirtualCardScreen for demo
      const MyCardScreen(),
      const Center(child: Text('Notes Screen')),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent, // Handled by BackgroundWrapper
      body: Stack(
        children: [
          const BackgroundWrapper(child: SizedBox.expand()),
          SafeArea(
            bottom: false,
            child: screens[currentIndex],
          ),
        ],
      ),
      extendBody: true,
      bottomNavigationBar: Container(
        color: Colors.transparent,
        child: SafeArea(
          top: false,
          child: CustomBottomNav(
            currentIndex: currentIndex,
            onTap: (index) {
              ref.read(bottomNavIndexProvider.notifier).state = index;
            },
          ),
        ),
      ),
    );
  }
}
