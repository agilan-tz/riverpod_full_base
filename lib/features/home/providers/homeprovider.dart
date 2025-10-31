import 'package:flutter_riverpod/legacy.dart';
import '../data/models/HomeState.dart';
import '../domain/repositories/HomeRepository.dart';
import '../presentation/viewmodels/homeViewModel.dart';

final homeControllerProvider =
StateNotifierProvider<HomeController, HomeState>((ref) {
  final repo = HomeRepository();
  return HomeController(repo);
});