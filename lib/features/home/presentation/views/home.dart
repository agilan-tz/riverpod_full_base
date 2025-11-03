import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_mvvm/features/home/presentation/views/todayappointmentcard.dart';
import 'package:riverpod_mvvm/features/home/presentation/views/upcomingAppointment.dart';
import '../../../../core/shared/widgets/corewidget.dart';
import '../../providers/homeprovider.dart';


class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  static const String routeName = '/main_screen';

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  @override
  void initState() {
    super.initState();

    /// Initialize after widget builds
    Future.microtask(() async {
      await ref.read(homeControllerProvider.notifier).init();
      await _apiCall();
    });

  }

  /// 🩺 Refresh all appointment and notification data
  Future<void> _apiCall() async {
    final format = DateFormat('yyyy-MM-dd');
    final today = DateTime.now();
    await ref.read(homeControllerProvider.notifier).getAppointmentDetails(
          startDate: format.format(today),
          endDate: format.format(today),
        );
    await ref.read(homeControllerProvider.notifier).notifications();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(homeControllerProvider);
    final notifier = ref.read(homeControllerProvider.notifier);

    return CoreWidget(
      loadingStatus: controller.isLoading,
      child: RefreshIndicator(
        onRefresh: _apiCall,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Row(
                  children: [
                    /// 🧑‍⚕️ Profile image
                    InkWell(
                      onTap: () {
                        // Handle image tap here
                      },
                      child: CircleAvatar(
                        radius: 30, // 60 / 2 = 30
                        backgroundColor: Colors.grey.shade200,
                        child: Image.asset('assets/images/28.jpg')

                      ),
                    ),

                    const SizedBox(width: 10),

                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome,',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 4),
                        SizedBox(
                          width: 200,
                          child: Text(
                            'Dr.Agilan S',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  notificationIconButton(),
                ],
              ),
              SizedBox(height: 28),
              TodayAppointmentsCard(
                careToClinic: controller.careToClinicList.length,
                careToHome: controller.careToHomeList.length,
                careToDigital: controller.careToDigitalList.length,
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Upcoming Appointments',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.31,
                        letterSpacing: 0.18,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              UpcomingSchedules(appointments: controller.upcomingAppointments,),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recent Consultations',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.31,
                        letterSpacing: 0.18,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              // RecentConsultations(patientDetails: recentVisitList),
              SizedBox(height: 70),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget notificationIconButton() {
    final controller = ref.watch(homeControllerProvider);
    return
      Stack(
        children: [
          IconButton(
            onPressed: () async {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //       builder: (_) => const Notifications()),
              // );
            },
            icon: SvgPicture.asset(
              controller.unReadNotifications > 0
                  ? 'assets/images/notification-fill.svg'
                  : 'assets/images/notification.svg',
              width: 28,
              height: 28,
            ),
          ),
        ],
      );
  }
}
