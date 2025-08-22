import 'package:flutter/material.dart';
import 'attendance.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key, required this.title});

  final String title;

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60.0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Icon(Icons.arrow_back_ios)),
            Text(
              'Dashboard',
              textAlign: TextAlign.center,
            ),
            Image.asset(
              "assets/login/teacher_logo.png",
              height: MediaQuery.of(context).size.height / 10,
              width: MediaQuery.of(context).size.width / 8,
            ),
          ],
        ),
      ),
      body: Center(
        child: GridView.count(
          crossAxisCount: 2,
          padding: EdgeInsets.fromLTRB(15, 10, 15, 5),
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Attendance(),
                  ),
                );
              },
              child: Image.asset(
                'assets/dashboard/attendance.png',
                width: 164,
                height: 120,
              ),
            ),
            Image.asset(
              'assets/dashboard/exam.png',
              width: 164,
              height: 120,
            ),
            Image.asset(
              'assets/dashboard/attendance.png',
              width: 164,
              height: 120,
            ),
            Image.asset(
              'assets/dashboard/attendance.png',
              width: 164,
              height: 120,
            )
          ],
        ),
      ),
    );
  }
}
