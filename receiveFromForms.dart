import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ThisScreenLaunchesForm(),
    );
  }
}

// ────────────────────────────────────────────────
// Display widget
// ────────────────────────────────────────────────
class ThisWidgetRespondsToFormData extends StatelessWidget {
  final bool isLoading;
  final String formData;

  const ThisWidgetRespondsToFormData({
    super.key,
    required this.isLoading,
    required this.formData,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Text('Form opened…');
    }
    return Text(formData);
  }
}

// ────────────────────────────────────────────────
// Form screen
// ────────────────────────────────────────────────
class ThisWidgetContainsTheForm extends StatefulWidget {
  const ThisWidgetContainsTheForm({super.key});

  @override
  State<ThisWidgetContainsTheForm> createState() =>
      _ThisWidgetContainsTheFormState();
}

class _ThisWidgetContainsTheFormState extends State<ThisWidgetContainsTheForm> {
  final _formKey = GlobalKey<FormState>();
  String _newData = 'default form data';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();          // triggers onSaved
      Navigator.of(context).pop(_newData);    // send data back
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Enter data'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter something';
                  }
                  return null; // valid
                },
                onSaved: (value) {
                  _newData = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────
// Main screen that launches the form
// ────────────────────────────────────────────────
class ThisScreenLaunchesForm extends StatefulWidget {
  const ThisScreenLaunchesForm({super.key});

  @override
  State<ThisScreenLaunchesForm> createState() => _ThisScreenLaunchesFormState();
}

class _ThisScreenLaunchesFormState extends State<ThisScreenLaunchesForm> {
  bool _isLoading = false;
  String _formData = 'app just loaded !';

  Future<void> _launchForm() async {
    setState(() => _isLoading = true);

    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => const ThisWidgetContainsTheForm(),
      ),
    );

    setState(() {
      _isLoading = false;
      if (result != null) {
        _formData = result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ThisWidgetRespondsToFormData(
              isLoading: _isLoading,
              formData: _formData,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isLoading ? null : _launchForm,
              child: const Text('Launch Form'),
            ),
          ],
        ),
      ),
    );
  }
}
