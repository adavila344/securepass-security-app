import 'package:http/http.dart' as http;

class BreachService {
  static bool useTestMode = false;

  static Future<String> checkEmail(String email) async {
    if (useTestMode) {
      if (email.contains("breach")) {
        return "⚠️ This email may have been breached";
      } else if (email.contains("safe")) {
        return "✅ No breach found";
      } else {
        return "Error checking breach";
      }
    } else {
      final url = Uri.parse(
        'https://haveibeenpwned.com/api/v3/breachedaccount/$email',
      );

      final response = await http.get(
        url,
        headers: {
          'hibp-api-key': '00000000000000000000000000000000',
          'user-agent': 'app_project',
        },
      );

      if (response.statusCode == 200) {
        return "⚠️ This email may have been breached";
      } else if (response.statusCode == 404) {
        return "✅ No breach found";
      } else {
        return "Error checking breach";
      }
    }
  }
}