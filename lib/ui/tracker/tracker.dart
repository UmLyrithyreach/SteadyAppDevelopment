import 'package:flutter/material.dart';
import '../../component/weekly_overview_card.dart';
import '../../component/stat_card.dart';
import '../../data/tracker_data.dart';
import '../../model/task.dart';

class TrackerContent extends StatelessWidget {
  final List<Task> tasks;
  final int completionRate;

  const TrackerContent({
    super.key,
    required this.tasks,
    required this.completionRate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 100,
          centerTitle: false,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Icon(
                    Icons.local_fire_department,
                    color: Colors.blue,
                    size: 25,
                  ),
                  SizedBox(width: 13),
                  Text(
                    '7-Day Streak',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(width: 80),
                  Icon(Icons.help_outline, color: Colors.blue, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Tokens: 3 / 5',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Text(
                "Low energy is okay. Start small today.",
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
        body: Container(
          color: Color(0xFFF0F6FE),
          child: ListView(
            children: <Widget>[
              WeeklyOverviewCard(stats: trackerStats),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: StatCard(
                        label: 'BEST STREAK',
                        value: '${trackerStats.bestStreak}',
                        subtext: 'days',
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: StatCard(
                        label: 'COMPLETED',
                        value: '$completionRate%',
                        subtext: 'rate',
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
    );
  }
}
