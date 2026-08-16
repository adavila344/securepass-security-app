import 'package:flutter/material.dart';

class StrengthCard extends StatelessWidget {
  final String status;
  final List<String> tips;
  final Color color;

  const StrengthCard({
    super.key,
    required this.status,
    required this.tips,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {

    double strengthValue = 0.2;

    if (status == "Medium") {
      strengthValue = 0.6;
    } else if (status == "Strong") {
      strengthValue = 1.0;
    }
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: color.withOpacity(0.2),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Column(
            children: [
            Text(
              'Password Strength',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              status,
              style: TextStyle(fontSize: 16),
            ),

              SizedBox(height: 10),

            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: strengthValue),
              duration: Duration(milliseconds: 500),
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  color: color,
                  backgroundColor: Colors.grey.shade800,
                  minHeight: 8,
                );
              },
            ),

            SizedBox(height: 10),

            Text(
              'Tips:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: tips
                    .map(
                      (tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      "• $tip",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                )
                    .toList(),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
