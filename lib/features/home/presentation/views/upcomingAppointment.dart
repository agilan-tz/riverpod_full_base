import 'package:flutter/material.dart';

import '../widgets/customerTile.dart';

class UpcomingSchedules extends StatefulWidget {
  const UpcomingSchedules({super.key, required this.appointments});
  final List appointments;

  @override
  State<UpcomingSchedules> createState() => _UpcomingSchedulesState();
}

class _UpcomingSchedulesState extends State<UpcomingSchedules> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    double screenHeight = MediaQuery.of(context).size.height;
    double containerHeight;

    if (screenHeight < 700) {
      containerHeight = screenHeight * 0.37;
    } else if (screenHeight < 850) {
      containerHeight = screenHeight * 0.34;
    } else {
      containerHeight = screenHeight * 0.32;
    }
    return Column(
      children: [
        Container(
          height: containerHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: PageView.builder(
            controller: PageController(viewportFraction: 1.0),
            itemCount: widget.appointments.length,
            itemBuilder: (context, index) {
              final item = widget.appointments[index];
              return CustomerTile(
                item: item,
                onPressed: (item) {
                  // Get.toNamed(AppointmentDetail.routeName, arguments: item);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
