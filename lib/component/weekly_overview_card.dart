import 'package:flutter/material.dart';
import '../model/stats.dart';

class WeeklyOverviewCard extends StatelessWidget {
  final Stats stats;

  const WeeklyOverviewCard({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(16),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Weekly Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: stats.weekDays.map((day) {
                return Column(
                  children: <Widget>[
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: day.isCompleted
                            ? Colors.blue
                            : day.isMissed
                                ? Colors.grey.shade300
                                : day.isFuture
                                    ? Colors.blue.shade100
                                    : Colors.white,
                        border: Border.all(
                          color: day.isCompleted || day.isMissed || day.isFuture
                              ? Colors.transparent
                              : Colors.blue,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: day.isCompleted
                            ? Icon(Icons.check, color: Colors.white, size: 24)
                            : day.isMissed
                                ? Icon(Icons.close, color: Colors.grey, size: 24)
                                : day.isFuture
                                    ? Text(day.day,
                                        style: TextStyle(
                                          color: Colors.blue.shade300,
                                          fontWeight: FontWeight.bold,
                                        ))
                                    : Text(day.day,
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontWeight: FontWeight.bold,
                                        )),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      day.day,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
