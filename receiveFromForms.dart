import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ThisPageHasInfoAndButton(),
    );
  }
}

class ThisWidgetContainsForm extends StatefulWidget {
  final String fieldName;

  ThisWidgetContainsForm({required this.fieldName});

  State<ThisWidgetContainsForm> createState() => _StateThisWidgetContainsForm();
}

class _StateThisWidgetContainsForm extends State<ThisWidgetContainsForm> {
  GlobalKey<FormState> formRef = GlobalKey<FormState>();

  String newString = "newStringValue";

  void submitNewDetails() {
    String outputString = newString;
    Navigator.pop(context, outputString);
  }

  String? stringValidator(String? receivedString, String? currString) {
    if (receivedString == currString) {
      return "same as existing details !";
    } else {
      if ((receivedString == null) | (receivedString!.trim().isEmpty)) {
        return "this field cannot be empty !";
      } else {
        return null;
      }
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change " + widget.fieldName /*+ " for the student"*/),
        backgroundColor: Colors.grey,
      ),
      body: Form(
        child: Column(
          //crossAxisAlignment : CrossAxisAlignment.center ,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            //Container(
            //width: 400,
            //height: 70,
            //child:
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Enter the new ' + widget.fieldName,
              ),
              validator: (stringValue) {
                return stringValidator(stringValue, newString);
              },
              onSaved: (stringValue) {
                newString = stringValue!;
              },
              //),
            ),
            //),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: Container(
                width: 200,
                height: 50,
                child: Row(
                  children: [
                    Text("Confirm changed " + widget.fieldName + "  "),
                    Icon(Icons.check),
                  ],
                ),
              ),
              onPressed: () {
                formRef.currentState!.save();
                submitNewDetails();
              },
            ),
          ],
        ),
        key: formRef,
      ),
    );
  }
}

class MiniBarGraph extends StatelessWidget {
  final int currValue;
  final int maxValue;

  MiniBarGraph({required this.currValue, required this.maxValue});

  Widget build(BuildContext context) {
    final double perc;
    if (maxValue == 0) {
      perc = 0;
    } else {
      perc = currValue / maxValue;
    }
    return Container(
      height: 20,
      width: 200,
      child: Row(
        //mainAxisAlignment : MainAxisAlignment.center,
        children: [
          Container(
            height: 20,
            width: perc * 200,
            color: ((perc >= 0.75) ? Colors.green : Colors.red),
          ),
          Expanded(child: Container(color: Colors.black)),
        ],
      ),
    );
  }
}

class ThisWidgetDisplaysStudentInfo extends StatelessWidget {
  final StudentData receivedData;
  final int totalDays;
  final void Function() openFormForEditingRollNo;
  final void Function() openFormForEditingName;
  final void Function() funcToIncreaseAttendance;
  final void Function() funcToDecreaseAttendance;
  final void Function(int) funcToUpdateAttendance;

  ThisWidgetDisplaysStudentInfo({
    required this.receivedData,
    required this.totalDays,
    required this.openFormForEditingRollNo,
    required this.openFormForEditingName,
    required this.funcToIncreaseAttendance,
    required this.funcToDecreaseAttendance,
    required this.funcToUpdateAttendance,
  });

  Widget build(BuildContext context) {
    String formattedAttendance =
        (receivedData.daysAttended).toString() + "/" + totalDays.toString();

    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 15,
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(receivedData.studentInfo.rollNo),
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: openFormForEditingRollNo,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(receivedData.studentInfo.name),
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: openFormForEditingName,
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MiniBarGraph(
                    currValue: receivedData.daysAttended,
                    maxValue: totalDays,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: funcToDecreaseAttendance,
                      ),
                      Text(formattedAttendance),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: funcToIncreaseAttendance,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Container(
            width: 400,
            height: 50,
            child: Slider(
              divisions: 20,
              activeColor: Colors.blue,
              min: 0,
              max: 100,
              value: 1.0 * receivedData.daysAttended,
              onChanged: (newValue) {
                funcToUpdateAttendance(newValue.floor());
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ThisPageHasInfoAndButton extends StatefulWidget {
  State<ThisPageHasInfoAndButton> createState() =>
      _ThisPageHasInfoAndButtonState();
}

class _ThisPageHasInfoAndButtonState extends State<ThisPageHasInfoAndButton> {
  StudentData studentData = StudentData(
    studentInfo: StudentInfo(rollNo: "defaultRollNo", name: "defaultName"),

    daysAttended: 0,
  );

  int totalDays = 100;

  Future<String> thisFunctionLaunchesForm(String fieldName) async {
    String result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ThisWidgetContainsForm(fieldName: fieldName),
      ),
    );
    return result;
  }

  void updateAttendance(int newValue) {
    if ((newValue > -1) & (newValue < 101)) {
      setState(() {
        studentData.daysAttended = newValue;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("The chosen value is invalid for attendance !")),
      );
    }
  }

  void increaseAttendance() {
    int newHigh;

    if (studentData.daysAttended == totalDays) {
      newHigh = totalDays;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Attendance cannot be higher than total number of lectures !",
          ),
        ),
      );
    } else {
      newHigh = studentData.daysAttended + 1;
    }

    setState(() {
      studentData.daysAttended = newHigh;
    });
  }

  void decreaseAttendance() {
    int newLow;

    if (studentData.daysAttended == 0) {
      newLow = 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Attendance cannot be lower than zero")),
      );
    } else {
      newLow = studentData.daysAttended - 1;
    }

    setState(() {
      studentData.daysAttended = newLow;
    });
  }

  void openFormForEditingRollNo() async {
    String newRollNo = await thisFunctionLaunchesForm("Roll No.");
    setState(() {
      studentData.studentInfo.rollNo = newRollNo;
    });
  }

  void openFormForEditingName() async {
    String newName = await thisFunctionLaunchesForm("Name");
    setState(() {
      studentData.studentInfo.name = newName;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change details"),
        backgroundColor: Colors.grey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ThisWidgetDisplaysStudentInfo(
              receivedData: studentData,
              totalDays: totalDays,
              openFormForEditingRollNo: openFormForEditingRollNo,
              openFormForEditingName: openFormForEditingName,
              funcToIncreaseAttendance: increaseAttendance,
              funcToDecreaseAttendance: decreaseAttendance,
              funcToUpdateAttendance: updateAttendance,
            ),
          ],
        ),
      ),
    );
  }
}

class ActiveInactiveColors {
  Color activeColor;
  Color inactiveColor;

  ActiveInactiveColors({
    required this.activeColor,
    required this.inactiveColor,
  });
}

class StudentInfo {
  String rollNo;
  String name;

  StudentInfo({required this.rollNo, required this.name});
}

class StudentData {
  StudentInfo studentInfo;
  int daysAttended;

  StudentData({required this.studentInfo, required this.daysAttended});
}
