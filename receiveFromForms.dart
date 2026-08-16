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
  //final GlobalKey<_ThisPageHasInfoAndButtonState> mainPageStateRef;

  //ThisWidgetContainsForm({required this.mainPageStateRef});

  State<ThisWidgetContainsForm> createState() => _StateThisWidgetContainsForm();
}

class _StateThisWidgetContainsForm extends State<ThisWidgetContainsForm> {
  //StudentInfo formData = StudentInfo(  ) ;

  GlobalKey<FormState> formRef = GlobalKey<FormState>();

  String newRollNo = "newDefaultRollNo";
  String newName = "newDefaultName";
  //int newAttendance = 1;

  StudentInfo packAsStudentInfo() {
    StudentInfo result = StudentInfo(
      rollNo: newRollNo,
      name: newName,
      //daysAttended: newAttendance,
    );
    return result;
  }

  void submitNewDetails() {
    StudentInfo newStudentInfo = packAsStudentInfo();
    Navigator.pop(context, newStudentInfo);
  }

  String? stringValidator(String? receivedString, String? currString ) {
    if (receivedString == currString ) {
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
      appBar: AppBar(title: Text("Add new details for the student")),
      body: Form(
        child: Column(
          mainAxisAlignment : MainAxisAlignment.center,
          spacing : 15 ,
          children: [
            /*Expanded(
		                         child:*/
            TextFormField(
              decoration : InputDecoration(
              labelText: 'Enter Roll No of the Student' ) ,
              validator: (rollNoValue) {
                return stringValidator(rollNoValue, newName );
              },
              onSaved: (rollNoValue) {
                newRollNo = rollNoValue!;
              },
              //),
            ),
            TextFormField(
              decoration : InputDecoration(
              labelText: 'Enter Name of the Student' ) ,
              validator: (nameValue) {
                return stringValidator(nameValue, newRollNo );
              },
              onSaved: (nameValue) {
                newName = nameValue!;
              },
              //),
            ),
            TextButton(
              child: Text("Confirm Changes"),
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

class ThisWidgetDisplaysStudentInfo extends StatelessWidget {
  final StudentData receivedData;

  ThisWidgetDisplaysStudentInfo(this.receivedData);

  Widget build(BuildContext context) {
    return Column(
      spacing : 15,
      children: [
        Text(receivedData.studentInfo.rollNo),
        Text(receivedData.studentInfo.name),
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
  StudentData studentData = StudentData(
    studentInfo: StudentInfo(rollNo: "defaultRollNo", name: "defaultName"),

    daysAttended: 0,
  );

  /*GlobalKey<_ThisPageHasInfoAndButtonState> stateRef =
	    GlobalKey<_ThisPageHasInfoAndButtonState>();
	*/
  Future<StudentInfo> thisFunctionLaunchesForm() async {
    StudentInfo result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ThisWidgetContainsForm(/*mainPageStateRef: stateRef*/),
      ),
    );
    return result;
  }

  void updateStudentDetails() async {
    StudentInfo newValues = await thisFunctionLaunchesForm();
    setState(() {
      studentData.studentInfo = newValues;
    });
  }

  //_ThisPageHasInfoAndButton( {super.key} );

  Widget build(BuildContext context) {
    ActiveInactiveColors buttonColors = ActiveInactiveColors(
      activeColor: Colors.grey,
      inactiveColor: Colors.blue,
    );

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            ThisWidgetDisplaysStudentInfo(studentData),
            ButtonToLaunchForm(
              /*mainPageStateRef : stateRef, */ activeInactiveColors:
                  buttonColors,
              funcToLaunchForm: updateStudentDetails,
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
