import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:8000";

  static Future<bool> acceptTerms() async {
    try {
      final response = await http.post(Uri.parse("$baseUrl/api/terms/accept"));

      return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
