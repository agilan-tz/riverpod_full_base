import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../data/models/userModel.dart';
import '../presentation/viewmodels/userViewModel.dart';

final userProvider =
AsyncNotifierProvider<UserViewModel, List<userModel>>(() => UserViewModel());

