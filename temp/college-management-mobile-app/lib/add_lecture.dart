import 'package:attendance/Scheduled_lectures.dart';
import 'package:flutter/material.dart';

class Add_lecture extends StatefulWidget {
  const Add_lecture({Key? key}) : super(key: key);

  @override
  State<Add_lecture> createState() => _Add_lectureState();
}

class _Add_lectureState extends State<Add_lecture> {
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
              'ADD LECTURE',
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
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(25, 25, 25, 5),
                child: Text('Lectue Title'),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 5, 25, 5),
                child: TextField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0)),
                      hintText: 'Text'),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(25, 25, 25, 5),
                child: Text('Subject'),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 5, 25, 5),
                child: TextField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0)),
                      hintText: 'Text'),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(25, 25, 25, 5),
                child: Text('Lecture Type'),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 5, 25, 5),
                child: TextField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0)),
                      hintText: 'Text'),
                ),
              ),
              Container(
                padding: EdgeInsetsDirectional.fromSTEB(10, 5, 0, 5),
                // color: Colors.blue,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(20, 2, 20, 0),
                          child: Text(
                            'Date',
                          ),
                        ),
                        Container(
                          padding:
                              EdgeInsetsDirectional.fromSTEB(15, 10, 0, 10),
                          height: MediaQuery.of(context).size.height * 0.1,
                          width: MediaQuery.of(context).size.width * 0.45,
                          child: TextField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0)),
                              hintText: "TEXT",
                              labelText: 'DATE',
                              prefixIcon: IconButton(
                                onPressed: () {
                                  showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2015, 8),
                                    lastDate: DateTime(2101),
                                  );
                                },
                                icon: Icon(Icons.calendar_today),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(20, 2, 20, 0),
                          child: Text('Time'),
                        ),
                        Container(
                          padding:
                              EdgeInsetsDirectional.fromSTEB(15, 10, 0, 10),
                          height: MediaQuery.of(context).size.height * 0.1,
                          width: MediaQuery.of(context).size.width * 0.45,
                          child: TextField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0)),
                              hintText: "TEXT",
                              prefixIcon: IconButton(
                                onPressed: () {
                                  showTimePicker(
                                      context: context,
                                      initialTime:
                                          TimeOfDay(hour: 00, minute: 00));
                                },
                                icon: Icon(Icons.access_time),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 25,
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(25, 0, 25, 5),
                child: Text('Description'),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 5, 25, 5),
                child: TextField(
                  minLines: 5,
                  maxLines: 10,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0)),
                      hintText: 'Text'),
                ),
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Scheduled_lectures(),
                      ),
                    );
                  },
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                      Color.fromRGBO(53, 21, 93, 10),
                    ),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    )),
                    // (Colors.blue.shade900),
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.white),
                    padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
                      EdgeInsetsDirectional.fromSTEB(130, 5, 130, 5),
                    ),
                  ),
                  child: Text('Generate'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
