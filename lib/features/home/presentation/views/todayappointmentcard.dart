import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TodayAppointmentsCard extends StatelessWidget {
  final int careToClinic;
  final int careToHome;
  final int careToDigital;

  const TodayAppointmentsCard({
    super.key,
    required this.careToClinic,
    required this.careToHome,
    required this.careToDigital,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final totalToday = careToClinic + careToHome + careToDigital;

    final List<_ChartData> chartData = [
      _ChartData('Clinic', careToClinic, const Color(0xFFFFA031)),
      _ChartData('Home', careToHome, const Color(0xFF00B2FF)),
      _ChartData('Digital', careToDigital, const Color(0xFF63D2CA)),
    ];

    return Container(
      padding: EdgeInsets.zero,
      margin: EdgeInsets.zero,
      height: height * 0.28,
      child: Stack(
        children: [
          /// 🟣 Background SVG
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.04),
              child: SvgPicture.asset(
                'assets/images/appointment_home_card_bg.svg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// Content
          Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header Row
                Row(
                  children: [
                    /// Left Section (Texts)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Today's Appointments",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          Text(
                            "Total: $totalToday appointments",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: width * 0.035,
                            ),
                          ),
                          SizedBox(height: height * 0.01),

                          /// View All Button
                          ElevatedButton.icon(
                            onPressed: () {
                              // TODO: Navigate to Appointments page
                            },
                            icon: SvgPicture.asset(
                              'assets/images/viewAll.svg',
                              color: const Color(0xFF623193),
                              width: width * 0.035,
                              height: width * 0.035,
                            ),
                            label: Text(
                              "View All",
                              style: TextStyle(
                                fontSize: width * 0.035,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF623193),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(width * 0.08),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.04,
                                vertical: 6,
                              ),
                              minimumSize: const Size(0, 28),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Right Section (Chart)
                    SizedBox(
                      width: width * 0.35,
                      height: height * 0.18,
                      child: SfCircularChart(
                        annotations: <CircularChartAnnotation>[
                          CircularChartAnnotation(
                            widget: Container(
                              width: width * 0.22,
                              height: width * 0.22,
                              decoration: const BoxDecoration(
                                color: Color(0xFFAD5FFB),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "$totalToday",
                                      style: TextStyle(
                                        fontSize: width * 0.06,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "Appointments",
                                      style: TextStyle(
                                        fontSize: width * 0.030,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                        series: <CircularSeries>[
                          DoughnutSeries<_ChartData, String>(
                            dataSource: chartData,
                            xValueMapper: (_ChartData data, _) => data.category,
                            yValueMapper: (_ChartData data, _) => data.value,
                            pointColorMapper: (_ChartData data, _) => data.color,
                            innerRadius: '85%',
                            radius: '100%',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacer(),

                /// Bottom stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatBox(
                      'C@C - ${careToClinic.toString().padLeft(2, '0')}',
                      const Color(0xFFFFA031),
                      width,
                    ),
                    _buildStatBox(
                      'C@H - ${careToHome.toString().padLeft(2, '0')}',
                      const Color(0xFF00B2FF),
                      width,
                    ),
                    _buildStatBox(
                      'C2D - ${careToDigital.toString().padLeft(2, '0')}',
                      const Color(0xFF63D2CA),
                      width,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🧱 Small colored box builder
  Widget _buildStatBox(String text, Color color, double width) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.02,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(width * 0.02),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: width * 0.035,
        ),
      ),
    );
  }
}

/// Chart Data class
class _ChartData {
  final String category;
  final int value;
  final Color color;

  _ChartData(this.category, this.value, this.color);
}
