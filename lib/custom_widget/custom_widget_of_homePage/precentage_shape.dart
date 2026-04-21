import 'package:first_task/core/helper.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class BalanceIndicator extends StatelessWidget {
  final double current;
  final double total;
  final double radius;
  final String? desText;
  final String available;

  BalanceIndicator({
    required this.current,
    required this.total,
    required this.radius,
    this.desText,
    required this.available,
  });

  @override
  Widget build(BuildContext context) {
    final percent = (total > 0)
        ? (current / total).clamp(0.0, 1.0)
        : 0.0;

    return CircularPercentIndicator(
      radius: radius,
      lineWidth: 5,
      percent: percent,
      animation: true,
      circularStrokeCap: CircularStrokeCap.round,
      progressColor: Colors.lightBlueAccent,
      backgroundColor: Colors.grey.shade800,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.visibility, color: Colors.grey.shade300),
          SizedBox(height: 5),
          Text(
            desText ?? "",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade300,
            ),
          ),
          SizedBox(height: 5),
          Text(
            formatMoney(current),
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
