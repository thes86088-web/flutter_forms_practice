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
      home: Scaffold(body: Center(child: ThisPageHasInfoAndButton())),
    );
  }
}

class ThisWidgetContainsForm extends StatefulWidget {
  final GlobalKey<_ThisPageHasInfoAndButtonState> mainPageStateRef;

  ThisWidgetContainsForm({required this.mainPageStateRef});

  State<ThisWidgetContainsForm> createState() => _StateThisWidgetContainsForm();
}

class _StateThisWidgetContainsForm extends State<ThisWidgetContainsForm> {
  //StudentInfo formData = StudentInfo(  ) ;
  String newRollNo = "newDefaultRollNo";
  String newName = "newDefaultName";
  int newAttendance = 1;

  StudentInfo packAsStudentInfo() {
    StudentInfo result = StudentInfo(
      rollNo: newRollNo,
      name: newName,
      daysAttended: newAttendance,
    );
    return result;
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add new details for the student")),
      body: Form(child: TextFormField(), key: widget.mainPageStateRef),
    );
  }
}

class ThisWidgetDisplaysStudentInfo extends StatelessWidget {
  final StudentInfo receivedData;

  ThisWidgetDisplaysStudentInfo(this.receivedData);

  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(receivedData.rollNo),
        Text(receivedData.name),
        Text((receivedData.daysAttended).toString()),
      ],
    );
  }
}

class ButtonToLaunchForm extends StatelessWidget {
  //final GlobalKey<_ThisPageHasInfoAndButtonState> mainPageStateRef;
  final ActiveInactiveColors activeInactiveColors;
  final Future<StudentInfo> Function() funcToLaunchForm;

  ButtonToLaunchForm({
    //required this.mainPageStateRef,
    required this.activeInactiveColors,
    required this.funcToLaunchForm,
  });

  Widget build(BuildContext context) {
    return ElevatedButton(
      //color : activeInactiveColors.activeColor,
      child: Text("Edit Details"),
      onPressed: () {
        //funcToLaunchForm( mainPageStateRef : mainPageStateRef );
        funcToLaunchForm();
      },
    );
  }
}

class ThisPageHasInfoAndButton extends StatefulWidget {
  State<ThisPageHasInfoAndButton> createState() =>
      _ThisPageHasInfoAndButtonState();
}

class _ThisPageHasInfoAndButtonState extends State<ThisPageHasInfoAndButton> {
  StudentInfo studentInfo = StudentInfo(
    rollNo: "defaultRollNo",
    name: "defaultName",
    daysAttended: 0,
  );
  GlobalKey<_ThisPageHasInfoAndButtonState> stateRef =
      GlobalKey<_ThisPageHasInfoAndButtonState>();

  Future<StudentInfo> thisFunctionLaunchesForm() async {
    StudentInfo result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ThisWidgetContainsForm(mainPageStateRef: stateRef),
      ),
    );
    return result;
  }

  //_ThisPageHasInfoAndButton( {super.key} );

  Widget build(BuildContext context) {
    ActiveInactiveColors buttonColors = ActiveInactiveColors(
      activeColor: Colors.grey,
      inactiveColor: Colors.blue,
    );

    return Column(
      children: [
        ThisWidgetDisplaysStudentInfo(studentInfo),
        ButtonToLaunchForm(
          /*mainPageStateRef : stateRef, */ activeInactiveColors: buttonColors,
          funcToLaunchForm: thisFunctionLaunchesForm,
        ),
      ],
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
  int daysAttended;

  StudentInfo({
    required this.rollNo,
    required this.name,
    required this.daysAttended,
  });
}
