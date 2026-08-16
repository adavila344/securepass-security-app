import 'package:app_project/widgets/breach_card.dart';
import 'package:flutter/material.dart';
import '../services/breach_service.dart';

class BreachScreen extends StatefulWidget {
  const BreachScreen({super.key});

  @override
  State<BreachScreen> createState() => _BreachScreenState();
}

class _BreachScreenState extends State<BreachScreen> {
  final TextEditingController _control = TextEditingController();
  String _result = '';
  Color strengthColor = Colors.grey;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Breach Checker'),
        centerTitle: true,
      ),
      body: Padding(
          padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 25,),
              Center(
                child: Text('Check if your email/password was breached'),
              ),
              const SizedBox(height: 25,),
              TextField(
                controller: _control,
                onChanged: (value) {
                  setState(() {
                    _result = '';
                    strengthColor = Colors.grey;
                  });
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Email',
                ),
              ),
              const SizedBox(height: 20,),
              ElevatedButton(
                onPressed: _isLoading ? null : _checkBreach,
                child: Text(_isLoading ? 'Checking...' : 'Check Breach'),
              ),
              const SizedBox(height: 10,),
              if (_isLoading)
                const CircularProgressIndicator(),
              const SizedBox(height: 20),
              if (_result.isNotEmpty) ...[
                BreachCard(result: _result, color: strengthColor),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
  Future<void> _checkBreach() async {
    String email = _control.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enter a valid email')),
      );
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enter a valid email')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _result = '';
    });

    await Future.delayed(Duration(seconds: 2)); // simulate API

    String result = await BreachService.checkEmail(email);

    setState(() {
      _result = result;
      _isLoading = false;

      if (result.toLowerCase().contains('breached')) {
        strengthColor = Colors.red;
      } else if (result.toLowerCase().contains('no breach')){
        strengthColor = Colors.green;
      }
      else {
        strengthColor = Colors.grey;
      }
    });
  }
}
