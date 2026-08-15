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

class ThisWidgetContainsTheForm extends StatefulWidget {
  State<ThisWidgetContainsTheForm> createState() =>
      _ThisWidgetContainsTheFormState();
}

class _ThisWidgetContainsTheFormState extends State<ThisWidgetContainsTheForm> {
  String newData = "default form data";

  void popNavigatorAndSendData() {
    Navigator.of(context).pop(newData);
  }

  Widget build(BuildContext context) {
    return Container(
      height: 2000,
      width: 2000,
      child: Form(
        child: Column(
          children: [
            TextFormField(
              validator: (value) {
                if (value == null) {
                  value = "value is null";
                }
                return "this validated : " + value;
              },
              onSaved: (value) {
                newData = value!;
              },
            ),
            TextButton(
              child: Text("Submitted"),
              onPressed: popNavigatorAndSendData,
            ),
          ],
        ),
      ),
    );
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
    String result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ThisWidgetContainsTheForm()),
    );
    //String result = "data received from Form";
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
              //String receivedFormData = await receiveFromForm();

              updateData(receivedFormData);
              backFromLoading();
            },
          ),
        ],
      ),
    );
  }
}
