import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riverpod_mvvm/features/mainscreen/presentation/viewmodels/MainScreenViewModel.dart';

import '../../../../shared/widgets/CustomBottomNavBar.dart';
import '../../../home/presentation/views/home.dart';
import '../../../profile/presentation/views/userList.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  static const String routeName = '/main_screen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(mainScreenProvider);
    final controller = ref.read(mainScreenProvider.notifier);

    final List<Widget> pages = [
      const Home(),
      Home(),
      const Home(),
      const UserView(),
    ];

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (!didPop) {
          if (currentIndex != 0) {
            controller.onItemTap(0);
          } else {
            bool shouldExit = await showExitDialog(context, ref);
            if (shouldExit) {
              if (Platform.isAndroid) {
                SystemNavigator.pop();
              } else if (Platform.isIOS) {
                exit(0);
              }
            }
          }
        }
      },
      child: Scaffold(
        body: pages[currentIndex],
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        extendBody: true,
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: currentIndex,
          onTap: controller.onItemTap,
        ),
      ),
    );
  }
}
Future<bool> showExitDialog(BuildContext context, WidgetRef ref) async {
  final size = MediaQuery.of(context).size;
  final height = size.height;

  final bool? shouldExit = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: height * 0.1,
              child: SvgPicture.asset(
                "assets/images/user_exit.svg",
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "Exit Application",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              "Are you sure you want to exit the app?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 24),

            // Exit Button
            SizedBox(
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                  child: const Text(
                    "Exit",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Cancel Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.black12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  // Example: reset bottom nav to home using ViewModel
                  ref.read(mainScreenProvider.notifier).onItemTap(0);
                  Navigator.of(context).pop(false);
                },
                child: const Text(
                  "Cancel",
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  return shouldExit ?? false;
}