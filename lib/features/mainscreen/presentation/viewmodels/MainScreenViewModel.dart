import 'package:flutter_riverpod/legacy.dart';

class MainscreenviewModel extends StateNotifier<int> {
  MainscreenviewModel() : super(0);

  void onItemTap(int index) => state = index;
}

final mainScreenProvider =
StateNotifierProvider<MainscreenviewModel, int>(
      (ref) => MainscreenviewModel(),
);
