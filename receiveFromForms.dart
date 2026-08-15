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
  final String formData;

  ThisWidgetRespondsToFormData({
    required this.formLaunched,
    required this.submittedSuccessfully,
    required this.formData,
  });

  Widget build(BuildContext context) {
    String content = "not launched";

    if (formLaunched) {
      if (submittedSuccessfully) {
        content = "this case is not possible";
      } else {
        content = "form opened !";
      }
    } else {
      if (submittedSuccessfully) {
        content = formData;
      } else {
        content = "app just loaded !";
      }
    }

    return Text(content);
  }
}

class ThisScreenLaunchesForm extends StatefulWidget {
  State<ThisScreenLaunchesForm> createState() => _ThisScreenLaunchesFormState();
}

class _ThisScreenLaunchesFormState extends State<ThisScreenLaunchesForm> {

  bool formLaunched = false;
  bool submittedSuccessfully = false;
  String formData = "default";

  Future<String> receiveFromForm() async {
    var tempCount = 0;
    while (tempCount < 100) {
      tempCount = tempCount + 1;
    }
    String result = "data received from Form";
    return result;
  }

  void updateData(String newFormData) {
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
    return Scaffold(
      body: Column(
        children: [
          ThisWidgetRespondsToFormData(
            formLaunched: formLaunched,
            submittedSuccessfully: submittedSuccessfully,
            formData: formData,
          ),
          ElevatedButton(
            child: Text("Launch Form"),
            onPressed: () async {
              showLoading();
              String receivedFormData = await receiveFromForm();
              updateData(receivedFormData);
              backFromLoading();
            },
          ),
        ],
      ),
    );
  }
}
