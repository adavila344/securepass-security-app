import 'package:app_project/screens/saved_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/password_input.dart';
import '../widgets/custom_button.dart';
import 'results_screen.dart';
import '../models/password_result.dart';



class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  Color strengthColor = Colors.grey;
  String title = "Password Strength";
  String status = "Not Checked Yet";
  List<String> tips = ["Tips will appear here"];
  List<PasswordResult> savedResults = [];
  bool _isLoading = false;
  @override

  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("SecurePass Security"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 35,),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.6),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Image.asset(
                  'lib/images/rbshield.png',
                  height: 60,
                ),
              ),
              const SizedBox(height: 35,),
              Center(
                child: Text('👋 Welcome'),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text('Check and Improve your Password Security!'),
              ),
              const SizedBox(height: 50),
              Container(

                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Center(
                    child: Text('Enter a Password: '),
                  ),
                  const SizedBox(height: 10),
                  PasswordInput(
                    controller: _controller,
                  ),
                  const SizedBox(height: 18),
                  _isLoading
                      ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      children: [
                        CircularProgressIndicator(color: Colors.redAccent),
                        SizedBox(height: 10),
                        Text(
                          "Analyzing...",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  )
                      : CustomButton(text: 'Analyze Password',
                    onPressed: _analyzePassword,
                    isPrimary: true,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/generator');
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 42),
                    ),
                    child: Text('Generate Password'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/breach');
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 42),
                    ),
                    child: Text('Check Breach'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SavedScreen(savedResults: savedResults),
                          )
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 42),
                    ),
                    child: Text('Saved Results'),
                  ),
                  const SizedBox(height: 20,),
                ],
              )
            ),
          ]
          ),
        ),
      ),
    );
  }

  Future<void> _analyzePassword()async {
    String password = _controller.text.trim();
    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a password"),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
    bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    bool hasNumber = password.contains(RegExp(r'[0-9]'));
    bool hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    List<String> tipsList = [];

      if (password.length < 8) {
        status = "Weak";
        strengthColor = Colors.red;
        tipsList.add("Use at least 8 characters");
      }

      if (!hasUppercase) {
        tipsList.add("Add an uppercase letter");
      }

      if (!hasLowercase) {
        tipsList.add("Add a lowercase letter");
      }

      if (!hasNumber) {
        tipsList.add("Add a number");
      }

      if (!hasSpecialChar) {
        tipsList.add("Add a special character");
      }

      if (tipsList.isEmpty && password.length >= 8) {
        status = "Strong";
        strengthColor = Colors.green;
        tips = ["Great password!"];
      } else if (password.length >= 8) {
        status = "Medium";
        strengthColor = Colors.orange;
        tips =tipsList;
      } else {
        tips = tipsList;
      }

    await Future.delayed(const Duration(seconds: 1));

    bool alreadyExists = savedResults.any(
          (result) => result.password == password,
    );

    if (!alreadyExists) {
      savedResults.add(
        PasswordResult(
          password: password,
          status: status,
          tips: tips,
          color: strengthColor,
        ),
      );
    }

    setState(() {
      _isLoading = false;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsScreen(
          status: status,
          tips: tips,
          color: strengthColor,
        ),
      ),
    );

    if (alreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Already saved")),
      );
    }
  }
}