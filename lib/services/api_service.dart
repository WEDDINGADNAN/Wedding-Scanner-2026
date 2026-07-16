import 'dart:convert';
import 'dart:html' as html;

class ApiService {
  static const String apiUrl =
      "https://script.google.com/macros/s/AKfycbxC6um4q0JKYRws6dV6AcD_p2NUDmd-pzHOhgQKtpFzY4GF7ra5YKx5_yJpfevOk7A-/exec";

  static Future<Map<String, dynamic>> getGuest(String id) async {
    final url = "$apiUrl?action=check&id=$id";

    final response = await html.HttpRequest.request(
      url,
      method: "GET",
    );

    return jsonDecode(response.responseText!);
  }

  static Future<Map<String, dynamic>> checkIn(String id) async {
    final url = "$apiUrl?action=checkin&id=$id";

    final response = await html.HttpRequest.request(
      url,
      method: "GET",
    );

    return jsonDecode(response.responseText!);
  }
}