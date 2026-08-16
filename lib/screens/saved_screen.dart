import 'package:flutter/material.dart';
import '../models/password_result.dart';

class SavedScreen extends StatefulWidget {
  final List<PasswordResult> savedResults;

  const SavedScreen({
    super.key,
    required this.savedResults,
  });

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passwords Results'),
        centerTitle: true,
      ),
      body: widget.savedResults.isEmpty
          ? const Center(child: Text('No saved results yet'))
          : ListView.builder(
        itemCount: widget.savedResults.length,
        itemBuilder: (context, index) {
          final result = widget.savedResults[index];

          return Card(
            margin: const EdgeInsets.all(10),
            color: result.color.withOpacity(0.2),
            child: ListTile(
              title: Text(result.password),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Strength: ${result.status}'),
                  ...result.tips.map((tip) => Text('• $tip')),
                ],
              ),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () {
                  setState(() {
                    widget.savedResults.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
