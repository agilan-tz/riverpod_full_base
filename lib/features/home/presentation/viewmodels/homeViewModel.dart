import 'package:flutter_riverpod/legacy.dart';
import 'package:intl/intl.dart';
import '../../data/models/HomeState.dart';
import '../../domain/repositories/HomeRepository.dart';



class HomeController extends StateNotifier<HomeState> {
  final HomeRepository _repository;

  HomeController(this._repository) : super(HomeState.initial()) {
    init();
  }

  Future<void> init() async {
    await notifications();
  }

  String extractCityName(String address) {
    List<String> parts = address.split(',');
    return parts.isNotEmpty ? parts.last.trim() : "";
  }

  String extractDay(String dateString) {
    DateTime date = DateTime.parse(dateString);
    return DateFormat('dd').format(date);
  }

  Future<void> getAppointmentDetails({
    required String startDate,
    required String endDate,
  }) async {
    state = state.copyWith(isLoading: true);

    final result = await _repository.fetchAppointments(
      startDate: startDate,
      endDate: endDate,
    );

    state = state.copyWith(
      isLoading: false,
      upcomingAppointments: result["upcomingAppointmentList"] ?? [],
      recentVisits: result["recentVisitList"] ?? [],
      careToClinicList: result["careToClinicList"] ?? [],
      careToHomeList: result["careToHomeList"] ?? [],
      careToDigitalList: result["careToDigitalList"] ?? [],
    );
  }

  Future<bool> acceptReject({required int id, required int status}) async {
    return await _repository.updateAppointmentStatus(id: id, status: status);
  }

  Future<void> notifications() async {
    state = state.copyWith(isLoading: true);

    final result = await _repository.fetchNotifications();

    state = state.copyWith(
      isLoading: false,
      notificationList: result["data"],
      unReadNotifications: result["unread"],
    );
  }

  Future<void> notificationsStatusUpdate(int id) async {
    state = state.copyWith(isLoading: true);
    final success = await _repository.markNotificationRead(id);
    if (success) await notifications();
    state = state.copyWith(isLoading: false);
  }

  void clearUnread() {
    state = state.copyWith(unReadNotifications: 0);
  }
}
