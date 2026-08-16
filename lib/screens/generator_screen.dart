import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import '../widgets/strength_card.dart';

class GeneratorScreen extends StatefulWidget {
  const GeneratorScreen({super.key});

  @override
  State<GeneratorScreen> createState() => _GeneratorScreenState();
}

class _GeneratorScreenState extends State<GeneratorScreen> {
  double _passwordLength=12;
  bool _hasUppercase = false;
  bool _hasLowercase = true;
  bool _hasNumbers = false;
  bool _hasSpecial = false;
  String _generatedPassword = '';
  String _strengthStatus = "";
  Color _strengthColor = Colors.grey;
  List<String> _strengthTips = [];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Secure Password Generator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 25,),
              Center(
                child: Text('Generate a secure password below'),
              ),
              const SizedBox(height: 25,),
              Text(
                "Password Length: ${_passwordLength.toInt()}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25,),
              Slider(
                  value: _passwordLength,
                  min: 8,
                  max: 20,
                  onChanged: (double value){
                    setState(() {
                      _passwordLength = value;
                    });
                  }
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _hasUppercase,
                    onChanged: (value) {
                      setState(() {
                        _hasUppercase = value!;
                      });
                    },
                  ),
                  Text("Uppercase"),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _hasLowercase,
                    onChanged: (value) {
                      setState(() {
                        _hasLowercase = value!;
                      });
                    },
                  ),
                  Text("Lowercase"),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _hasNumbers,
                    onChanged: (value) {
                      setState(() {
                        _hasNumbers = value!;
                      });
                    },
                  ),
                  Text("Numbers"),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Checkbox(
                    value: _hasSpecial,
                    onChanged: (value) {
                      setState(() {
                        _hasSpecial = value!;
                      });
                    },
                  ),
                  Text("Special Characters"),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                  onPressed: _generatePassword, 
                  child: Text('Generate Password')
              ),
              SizedBox(height: 25),
              if (_generatedPassword.isNotEmpty)
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                    padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text('Generated Password: ',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        _generatedPassword,
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                      ),
                      Center(
                        child: TextButton.icon(
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white70,
                            ),
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: _generatedPassword),
                            );
                        
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Password copied!'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.copy, size: 18,),
                          label: const Text('Copy'),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      StrengthCard(
                        status: _strengthStatus,
                        tips: _strengthTips,
                        color: _strengthColor,
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _generatePassword(){
    String chars = '';
    Random random = Random();
    String password = '';

    if(_hasLowercase){
      chars += 'abcdefghijklmnopqrstuvwxyz';
    }
    if (_hasUppercase){
      chars += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    }
    if(_hasSpecial){
      chars += '!@#\$%^&*()';
    }
    if(_hasNumbers){
      chars += '0123456789';
    }
    if (chars.isEmpty) {
      setState(() {
        _generatedPassword = '';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Select at least one option')),
      );
      return;
    }
    for (int i = 0; i<_passwordLength.toInt(); i++){
      password += chars[random.nextInt(chars.length)];
    }
    setState(() {
      _generatedPassword = password;
    });

    int types = 0;
    if (_hasUppercase) types++;
    if (_hasLowercase) types++;
    if (_hasNumbers) types++;
    if (_hasSpecial) types++;

    List<String> tipsList = [];

    if (!_hasUppercase) tipsList.add("Add uppercase letters");
    if (!_hasLowercase) tipsList.add("Add lowercase letters");
    if (!_hasNumbers) tipsList.add("Add numbers");
    if (!_hasSpecial) tipsList.add("Add special characters");

    if (_passwordLength >= 12 && types >= 3) {
      _strengthStatus = "Strong";
      _strengthColor = Colors.green;
      _strengthTips = ["Great password!"];
    }
    else if (_passwordLength >= 8 && types >= 2) {
      _strengthStatus = "Medium";
      _strengthColor = Colors.orange;
      _strengthTips = tipsList;
    }
    else {
      _strengthStatus = "Weak";
      _strengthColor = Colors.red;
      _strengthTips = tipsList;
    }
  }
}
