import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomerTile extends StatelessWidget {
  final Function(dynamic)? onPressed;
  final dynamic item;
  final bool isSelected;
  final bool showFee;

  const CustomerTile({
    super.key,
    required this.onPressed,
    required this.item,
    this.isSelected = false,
    this.showFee = true,
  });

  @override
  Widget build(BuildContext context) {
    var patient = item["customer"] ?? {};
    var age = patient["age"].toString();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: () => onPressed?.call(item),
      child: IntrinsicHeight(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: height * 0.012,
                left: width * 0.025,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Profile Image
                  buildPatientAvatar(patient, width),

                  /// Info Section
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: height * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: height * 0.015),
                          Text(
                            '${patient['first_name'] ?? ''} ${patient['last_name'] ?? ''}',
                            style: TextStyle(
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                              letterSpacing: 0.14,
                            ),
                          ),
                          SizedBox(height: height * 0.006),
                          Text(
                            '${patient['g_med_id']}',
                            style: TextStyle(
                              color: const Color(0xFF585858),
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w400,
                              height: 1.3,
                              letterSpacing: 0.14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Status Button
                  Padding(
                    padding: EdgeInsets.only(
                      right: width * 0.04,
                      bottom: height * 0.025,
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      // width:width * 0.20,
                      height: height * 0.03,
                      decoration: BoxDecoration(
                        color: const Color(0xFF00B2FF),
                        borderRadius: BorderRadius.circular(width * 0.03),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 3,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4, right: 4),
                        child: Text(
                          'Care TO Clinic',
                          style: TextStyle(
                            fontSize: width * 0.028,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.012),

            Container(
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1, color: const Color(0xFFF5F5F5)),
                ),
              ),
            ),

            SizedBox(height: height * 0.008),

            /// Booking Details
            Padding(
              padding: EdgeInsets.only(left: width * 0.025),
              child: Text.rich(
                TextSpan(
                  text: 'Booking Details',
                  style: TextStyle(
                    color: const Color(0xFF585858),
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(
                      text: 'C@C',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: height * 0.006),

            // Age & Blood Group
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.025),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Age',
                      style: TextStyle(
                        color: const Color(0xFF585858),
                        fontSize: width * 0.035,
                      ),
                      children: [
                        age == '0' || age == '' || age == null
                            ? TextSpan(
                                text: 'N/A',
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.w600,
                                ),
                              )
                            : TextSpan(
                                text: '${age} Years' ?? '-',
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ],
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      text: 'Blood Group: ',
                      style: TextStyle(
                        color: const Color(0xFF585858),
                        fontSize: width * 0.035,
                      ),
                      children: [
                        TextSpan(
                          text: patient["blood_group"],
                          style: TextStyle(
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.006),

            /// Mobile & Gender
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.025),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Mobile Number: ',
                      style: TextStyle(
                        color: const Color(0xFF585858),
                        fontSize: width * 0.035,
                      ),
                      children: [
                        TextSpan(
                          text: patient["mobile_no"] ?? 'N/A',
                          style: TextStyle(
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      text: 'Gender',
                      style: TextStyle(
                        color: const Color(0xFF585858),
                        fontSize: width * 0.035,
                      ),
                      children: [
                        TextSpan(
                          text: patient["gender"] ?? '-',
                          style: TextStyle(
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// Bottom Booking Time Area
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(width * 0.04),
              decoration: BoxDecoration(
                color: item["schedule_status"] == 2
                    ? const Color(0xFFF2F2F7)
                    : item["schedule_status"] == 3
                    ? const Color(0xFFFCEBEB)
                    : const Color(0xFFE8F7EB),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(width * 0.02),
                  bottomRight: Radius.circular(width * 0.02),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Date & Time",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: width * 0.035,
                    ),
                  ),
                  SizedBox(height: height * 0.004),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/images/clock.svg',
                        width: 14,
                        height: 14,
                      ),
                      SizedBox(width: width * 0.01),
                      Text(
                        item['start_time'],
                        style: TextStyle(fontSize: width * 0.035),
                      ),
                      SizedBox(width: width * 0.025),
                      SvgPicture.asset(
                        'assets/images/calendar_12.svg',
                        width: 14,
                        height: 14,
                      ),
                      SizedBox(width: width * 0.01),
                      Text(
                        item['schedule_date'],
                        style: TextStyle(fontSize: width * 0.035),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildPatientAvatar(Map<String, dynamic> patient, double width) {
  final imageUrl = patient['image_path'] ?? '';
  final firstName = (patient['first_name'] ?? '').toString();
  final lastName = (patient['last_name'] ?? '').toString();
  final initials = _generateInitials(firstName, lastName);

  return Container(
    width: width * 0.18,
    height: width * 0.18,
    margin: EdgeInsets.only(right: width * 0.03),
    child: CircleAvatar(
      backgroundColor: Colors.grey.shade300,
      backgroundImage: (imageUrl.isNotEmpty) ? NetworkImage(imageUrl) : null,
      child: imageUrl.isEmpty
          ? Text(
              initials,
              style: TextStyle(
                fontSize: width * 0.05,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            )
          : null,
    ),
  );
}

/// Helper to create initials (e.g. "John Doe" → "JD")
String _generateInitials(String firstName, String lastName) {
  String f = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
  String l = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
  return '$f$l';
}
