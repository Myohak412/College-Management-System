import 'package:flutter/material.dart';

class Scheduled_lectures extends StatefulWidget {
  const Scheduled_lectures({Key? key}) : super(key: key);

  @override
  State<Scheduled_lectures> createState() => _Scheduled_lecturesState();
}

class _Scheduled_lecturesState extends State<Scheduled_lectures> {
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
              'Schedule Lectures',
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
        child: Column(
          children: [
            Card(
              child: Text('Computer Science Subject to study'),
              //   Text(
              //   'Subject : MATHS',
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
