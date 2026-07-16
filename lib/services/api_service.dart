import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiUrl =
      "https://script.google.com/a/macros/manarhajj.com/s/AKfycbxC6um4q0JKYRws6dV6AcD_p2NUDmd-pzHOhgQKtpFzY4GF7ra5YKx5_yJpfevOk7A-/exec";

  static Future<Map<String, dynamic>> getGuest(String id) async {

    final response = await http.get(
      Uri.parse("$apiUrl?action=check&id=$id"),
    );

    print("STATUS = ${response.statusCode}");
    print("BODY = ${response.body}");

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> checkIn(String id) async {

    final response = await http.get(
      Uri.parse("$apiUrl?action=checkin&id=$id"),
    );

    print("STATUS = ${response.statusCode}");
    print("BODY = ${response.body}");

    return jsonDecode(response.body);
  }
}