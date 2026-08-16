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

  GlobalKey<FormState> formRef = GlobalKey<FormState>();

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

  void submitNewName() {
    StudentInfo newStudentInfo = packAsStudentInfo();
    Navigator.pop(context, newStudentInfo);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add new details for the student")),
      body: Form(
        child: Column(
          children: [
            /*Expanded(
              child:*/
            TextFormField(
              validator: (nameValue) {
                if (nameValue == newName) {
                  return "same as existing details !";
                } else {
                  if ((nameValue == null) | (nameValue!.isEmpty)) {
                    return "this field cannot be empty !";
                  } else {
                    return null;
                  }
                }
              },
              onSaved: (nameValue) {
                newName = nameValue!;
              },
              //),
            ),
            TextButton(
              child: Text("Confirm Name"),
              onPressed: () {
                formRef.currentState!.save();
                submitNewName();
              },
            ),
          ],
        ),
        key: formRef,
      ),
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
  //final Future<StudentInfo> Function() funcToLaunchForm;
  final void Function() funcToLaunchForm;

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

  void updateStudentDetails() async {
    StudentInfo newValues = await thisFunctionLaunchesForm();
    setState(() {
      studentInfo = newValues;
    });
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
          funcToLaunchForm: updateStudentDetails,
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
