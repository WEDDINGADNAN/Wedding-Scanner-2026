import 'dart:convert';
import 'dart:html' as html;

class ApiService {
  static const String apiUrl =
      "https://script.google.com/macros/s/AKfycbxC6um4q0JKYRws6dV6AcD_p2NUDmd-pzHOhgQKtpFzY4GF7ra5YKx5_yJpfevOk7A-/exec";

  static Future<Map<String, dynamic>> getGuest(String id) async {
    try {
      final url = "$apiUrl?action=check&id=$id";

      final response = await html.HttpRequest.request(
        url,
        method: "GET",
      );

      print("========== GET GUEST ==========");
      print("STATUS: ${response.status}");
      print("BODY: ${response.responseText}");

      return jsonDecode(response.responseText!);
    } catch (e, stack) {
      print("========== GET GUEST ERROR ==========");
      print(e);
      print(stack);
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> checkIn(String id) async {
    try {
      final url = "$apiUrl?action=checkin&id=$id";

      final response = await html.HttpRequest.request(
        url,
        method: "GET",
      );

      print("========== CHECK IN ==========");
      print("STATUS: ${response.status}");
      print("BODY: ${response.responseText}");

      return jsonDecode(response.responseText!);
    } catch (e, stack) {
      print("========== CHECK IN ERROR ==========");
      print(e);
      print(stack);
      rethrow;
    }
  }
}