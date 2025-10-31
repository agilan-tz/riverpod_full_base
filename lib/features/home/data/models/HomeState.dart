import 'package:flutter/foundation.dart';

@immutable
class HomeState {
  final bool isLoading;
  final String firstName;
  final String lastName;
  final String imagePath;

  final List<dynamic> upcomingAppointments;
  final List<dynamic> recentVisits;
  final List<dynamic> careToClinicList;
  final List<dynamic> careToHomeList;
  final List<dynamic> careToDigitalList;
  final List<dynamic> notificationList;

  final int unReadNotifications;

  const HomeState({
    required this.isLoading,
    required this.firstName,
    required this.lastName,
    required this.imagePath,
    required this.upcomingAppointments,
    required this.recentVisits,
    required this.careToClinicList,
    required this.careToHomeList,
    required this.careToDigitalList,
    required this.notificationList,
    required this.unReadNotifications,
  });

  /// 🏁 Initial state
  factory HomeState.initial() {
    return const HomeState(
      isLoading: false,
      firstName: '',
      lastName: '',
      imagePath: '',
      upcomingAppointments: [],
      recentVisits: [],
      careToClinicList: [],
      careToHomeList: [],
      careToDigitalList: [],
      notificationList: [],
      unReadNotifications: 0,
    );
  }

  /// 🧱 Copy with updated values
  HomeState copyWith({
    bool? isLoading,
    String? firstName,
    String? lastName,
    String? imagePath,
    List<dynamic>? upcomingAppointments,
    List<dynamic>? recentVisits,
    List<dynamic>? careToClinicList,
    List<dynamic>? careToHomeList,
    List<dynamic>? careToDigitalList,
    List<dynamic>? notificationList,
    int? unReadNotifications,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      imagePath: imagePath ?? this.imagePath,
      upcomingAppointments: upcomingAppointments ?? this.upcomingAppointments,
      recentVisits: recentVisits ?? this.recentVisits,
      careToClinicList: careToClinicList ?? this.careToClinicList,
      careToHomeList: careToHomeList ?? this.careToHomeList,
      careToDigitalList: careToDigitalList ?? this.careToDigitalList,
      notificationList: notificationList ?? this.notificationList,
      unReadNotifications: unReadNotifications ?? this.unReadNotifications,
    );
  }

  /// 📋 Debug-friendly printout
  @override
  String toString() {
    return 'HomeState(isLoading: $isLoading, upcomingAppointments: ${upcomingAppointments.length}, '
        'recentVisits: ${recentVisits.length}, unread: $unReadNotifications)';
  }
}
