import 'package:attendance/add_lecture.dart';
import 'package:flutter/material.dart';

class Attendance extends StatefulWidget {
  const Attendance({Key? key}) : super(key: key);

  @override
  State<Attendance> createState() => _AttendanceState();
}

class _AttendanceState extends State<Attendance> {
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
              child: Icon(Icons.arrow_back_ios),
            ),
            Text(
              'Attendance',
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
      body: Column(children: [
        Container(
          decoration:
              BoxDecoration(border: Border.all(color: Colors.transparent)),
          child: ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
              shrinkWrap: true,
              children: [
                Row(children: [
                  Image.asset(
                    'assets/attendance/add_lecture.png',
                    height: MediaQuery.of(context).size.height / 10,
                    width: MediaQuery.of(context).size.width / 8,
                  ),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text(
                    'Add Lecture',
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  Spacer(),
                  // SizedBox(
                  //   width: 125.0,
                  // ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Add_lecture(),
                        ),
                      );
                    },
                    icon: Icon(Icons.arrow_forward_ios_sharp),
                  )
                ]),
                Row(children: [
                  Image.asset(
                    'assets/attendance/schedule_lecture.png',
                    height: MediaQuery.of(context).size.height / 10,
                    width: MediaQuery.of(context).size.width / 8,
                  ),
                  SizedBox(
                    width: 10.0,
                  ),
                  Text(
                    'Scheduled Lecture',
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  // SizedBox(
                  //   width: 55.0,
                  // ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_forward_ios_sharp),
                  )
                ])
              ]),
        ),
      ]),
    );
  }
}
