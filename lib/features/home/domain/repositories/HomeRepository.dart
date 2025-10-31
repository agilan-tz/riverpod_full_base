import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/http_repository.dart';
import 'package:flutter/foundation.dart';

class HomeRepository {
  /// 📅 Get appointments
  Future<Map<String, dynamic>> fetchAppointments({
    required String startDate,
    required String endDate,
  }) async {
    var request = {
      "start_date": startDate,
      "end_date": endDate,
    };
    String query = request.entries.map((e) => '${e.key}=${e.value}').join('&');

    final response = await HttpRepository.apiRequest(
      RequestType.get,
      '${ApiConstants.PROVIDER_APPOINTMENTS}?$query',
    );

    if (!response.success) {
      debugPrint('${response.data["message"]}');
      return {};
    }

    var approvedList = [];
    var completedList = [];
    var careToClinicList = [];
    var careToHomeList = [];
    var careToDigitalList = [];

    final data = response.data['data'] as List;

    for (var e in data) {
      final status = e["schedule_status"];
      final consultationId = e["consultation_id"];

      if ([1, 5, 6, 7, 8, 10].contains(status)) {
        approvedList.add(e);
      } else if (status == 2 || status == 3) {
        completedList.add(e);
      }

      if (consultationId == 1 || consultationId == 4) {
        careToClinicList.add(e);
      } else if (consultationId == 2) {
        careToHomeList.add(e);
      } else if (consultationId == 3) {
        careToDigitalList.add(e);
      }
    }

    return {
      "upcomingAppointmentList": approvedList,
      "recentVisitList": completedList,
      "careToClinicList": careToClinicList,
      "careToHomeList": careToHomeList,
      "careToDigitalList": careToDigitalList,
    };
  }

  /// ✅ Accept / Reject appointment
  Future<bool> updateAppointmentStatus({
    required int id,
    required int status,
  }) async {
    final request = {"status": status};
    final response = await HttpRepository.apiRequest(
      RequestType.put,
      'api/appointment/$id',
      request: request,
    );

    if (!response.success) {
      debugPrint('Error: ${response.data}');
      return false;
    }
    return true;
  }

  /// 🔔 Notifications
  Future<Map<String, dynamic>> fetchNotifications() async {
    final response =
    await HttpRepository.apiRequest(RequestType.get, ApiConstants.NOTIFICATION_LIST);

    if (!response.success) return {"data": [], "unread": 0};

    final data = response.data['data'] as List;
    int unReadCount = data.where((e) => e["is_read"] == false).length;

    return {"data": data, "unread": unReadCount};
  }

  /// ✅ Mark notification as read
  Future<bool> markNotificationRead(int id) async {
    final response = await HttpRepository.apiRequest(
      RequestType.put,
      '${ApiConstants.NOTIFICATION_READ}/$id',
    );
    return response.success;
  }
}
