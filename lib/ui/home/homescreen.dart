import 'package:flutter/material.dart';
import '../../component/task_card.dart';
import '../../data/habits.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  final int days = 7;
  bool pluralCheck() {
    if (days == 1) return false;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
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
                    pluralCheck() ? "$days-Day Streak" : "$days-Day Streak",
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
          child: ListView.builder(
            itemCount: habits.length,
            itemBuilder: (context, index) {
              return TaskCard(
                task: habits[index],
                onDelete: () {
                  // Handle delete
                },
              );
            },
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          unselectedItemColor: Colors.blue.shade200,
          selectedItemColor: Colors.blue,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today),
              label: 'Tracker',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.visibility),
              label: 'Inspire',
            ),
          ],
        ),
      ),
    );
  }
}
