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
      home: ThisScreenLaunchesForm(),
    );
  }
}

class ThisWidgetRespondsToFormData extends StatelessWidget {
  final bool formLaunched;
  final bool submittedSuccessfully;
  final FormData formData;

  ThisWidgetRespondsToFormData({
    required this.formLaunched,
    required this.submittedSuccessfully,
    required this.formData,
  });

  /*
  ThisWidgetRespondsToFormData( bool flag, this.formData ){
    this.submittedSuccessfully = flag ;
  }
  */

  Color colorBasedOnFormData(FormData fD) {
    return Color.fromARGB(100, fD.red, fD.green, fD.blue);
  }

  Widget build(BuildContext context) {
    String labelContent = (submittedSuccessfully)
        ? "form Submitted !"
        : "default";

    Color chosenColor = (submittedSuccessfully)
        ? colorBasedOnFormData(formData)
        : Colors.black87;

    return Column(
      children: [
        Center(child: Text(labelContent)),
        Container(color: chosenColor, height: 200, width: 200),
      ],
    );
  }
}

class ThisScreenLaunchesForm extends StatefulWidget {
  State<ThisScreenLaunchesForm> createState() => _ThisScreenLaunchesFormState();
}

class _ThisScreenLaunchesFormState extends State<ThisScreenLaunchesForm> {
  //Widget displayFormInfo () {}

  //String content = " No data obtained from the form yet ";
  bool formLaunched = false;
  bool submittedSuccessfully = false;
  FormData formData = FormData(0, 0, 0);

  Future<FormData> receiveFromForm() async {
    var tempCount = 0;
    while (tempCount < 100) {
      tempCount = tempCount + 1;
    }
    //Future< FormData > result = FormData(13, 13, 13);
    FormData result = FormData(13, 13, 13);
    return result;
    //return FormData( 13, 13, 13 );
  }

  void updateData(FormData newFormData) {
    setState(() {
      formData = newFormData;
    });
  }

  void showLoading() {
    setState(() {
      formLaunched = true;
      submittedSuccessfully = false;
    });
  }

  void backFromLoading() {
    setState(() {
      formLaunched = false;
      submittedSuccessfully = true;
    });
  }

  Widget build(BuildContext context) {
    final Widget content;

    if (formLaunched == true && submittedSuccessfully == false) {
      content = CircularProgressIndicator();
    } else {
      content = ThisWidgetRespondsToFormData(
        formLaunched: formLaunched,
        submittedSuccessfully: submittedSuccessfully,
        formData: formData,
      );
    }

    /*if (formLaunched) {
      if (submittedSuccessfully) {
        content = ThisWidgetRespondsToFormData(
          formLaunched: formLaunched,
          submittedSuccessfully: submittedSuccessfully,
          formData: formData,
        );
      } else {
        content = CircularProgressIndicator();
      }
    } else {
        content = ThisWidgetRespondsToFormData(
        formLaunched: formLaunched,
        submittedSuccessfully: submittedSuccessfully,
        formData: formData,
      );
    }
    */
    return Scaffold(
      body: Column(
        children: [
          /*Text( content )*/
          content,

          /*ThisWidgetRespondsToFormData(
            formLaunched : formLaunched,
            submittedSuccessfully : submittedSuccessfully,
            formData : formData,
          ),*/
          ElevatedButton(
            child: Text("Launch Form"),
            onPressed: () async {
              showLoading();
              //Future< FormData > receivedFormData = await receiveFromForm( );
              FormData receivedFormData = await receiveFromForm();

              updateData(receivedFormData);
              backFromLoading();

              //Navigator.of(context).push( MaterialPage  );
            },
          ),
        ],
      ),
    );
  }
}

class FormData {
  int red;
  int green;
  int blue;
  FormData(this.red, this.green, this.blue);
}
