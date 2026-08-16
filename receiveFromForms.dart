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
      home: ThisPageHasInfoAndButton()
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

  String newString = "newStringValue";

  //int newAttendance = 1;

  /*
  StudentInfo packAsStudentInfo() {
    StudentInfo result = StudentInfo(
      rollNo: newRollNo,
      name: newName,
      //daysAttended: newAttendance,
    );
    return result;
  }
  */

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
      appBar: AppBar(title: Text("Add new details for the student")),
      body: Form(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Enter the new value'),
              validator: (stringValue) {
                return stringValidator(stringValue, newString);
              },
              onSaved: (stringValue) {
                newString = stringValue!;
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
      height : 20,
      width: 200,
      child: Row(
        children: [
          Container(
            height : 20,
            width: perc*200,
            color: ((perc >= 0.75) ? Colors.green : Colors.red),
          ),
          Expanded(child: Container( color : Colors.black)),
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

  ThisWidgetDisplaysStudentInfo({
    required this.receivedData,
    required this.totalDays,
    required this.openFormForEditingRollNo,
    required this.openFormForEditingName,
  });

  Widget build(BuildContext context) {
    return Center(
      child: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        spacing: 15,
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
          MiniBarGraph(
            currValue: receivedData.daysAttended,
            maxValue: totalDays,
          ),
        ],
      ),
    );
  }
}

/*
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
*/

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
  Future<String> thisFunctionLaunchesForm() async {
    String result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ThisWidgetContainsForm(/*mainPageStateRef: stateRef*/),
      ),
    );
    return result;
  }

  void openFormForEditingRollNo() async {
    String newRollNo = await thisFunctionLaunchesForm();
    setState(() {
      studentData.studentInfo.rollNo = newRollNo;
    });
  }

  void openFormForEditingName() async {
    String newName = await thisFunctionLaunchesForm();
    setState(() {
      studentData.studentInfo.name = newName;
    });
  }

  /*
   void updateStudentDetails() async {
    StudentInfo newValues = await thisFunctionLaunchesForm();
    setState(() {
      studentData.studentInfo = newValues;
    });
  }
  */
  //_ThisPageHasInfoAndButton( {super.key} );

  Widget build(BuildContext context) {
    /*ActiveInactiveColors buttonColors = ActiveInactiveColors(
      activeColor: Colors.grey,
      inactiveColor: Colors.blue,
    );
    */

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            ThisWidgetDisplaysStudentInfo(
              receivedData: studentData,
              totalDays: 100,
              openFormForEditingRollNo: openFormForEditingRollNo,
              openFormForEditingName: openFormForEditingName,
            ),
            /*ButtonToLaunchForm(
              /*mainPageStateRef : stateRef, */ activeInactiveColors:
                  buttonColors,
              funcToLaunchForm: updateStudentDetails,
            ),*/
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
