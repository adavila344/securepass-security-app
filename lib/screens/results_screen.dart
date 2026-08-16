import 'package:app_project/widgets/strength_card.dart';
import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  final String status;
  final List<String> tips;
  final Color color;

  const ResultsScreen ({
    super.key,
    required this.status,
    required this.tips,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Results'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 25,),
              Text(
                "Note: Results are not stored permanently for security reasons.",
                style: TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10,),
              Center(
                child: Text('The results are as follows: '),
              ),
              const SizedBox(height: 10,),
              StrengthCard(
                  status: status, tips: tips, color: color
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Save & Go Back"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
