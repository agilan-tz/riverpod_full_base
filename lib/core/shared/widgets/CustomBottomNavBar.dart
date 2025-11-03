import 'package:flutter/material.dart';
class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final List<String> _icons = const [
    'assets/images/home',
    'assets/images/schedule',
    'assets/images/earning',
    'assets/images/settings',
  ];

  List<String> get _labels => [
   'Home',
    'Schedule',
    'Earnings',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, -4),
            blurRadius: 12,
            spreadRadius: 0,
          ),
        ],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: currentIndex,
        onTap: onTap,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        showUnselectedLabels: true,
        items: List.generate(_icons.length, (index) {
          Widget iconWidget;
          iconWidget = Image.asset(
            "${currentIndex != index ? _icons[index] : '${_icons[index]}_fill'}.png",
            height: 24,
            width: 24,
          );

          return BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [iconWidget, const SizedBox(height: 4)],
            ),
            label: _labels[index],
          );
        }),
      ),
    );
  }
}
