import 'package:flutter/animation.dart';

class PasswordResult {
  final String password;
  final String status;
  final List<String> tips;
  final Color color;

  PasswordResult({
    required this.password,
    required this.status,
    required this.tips,
    required this.color,
  });
}