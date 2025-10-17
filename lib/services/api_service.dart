import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.1.24:8085";

  // ================= Pegawai =================
  static Future<List<dynamic>> getPegawai() async {
    final response = await http.get(Uri.parse("$baseUrl/listPegawai.php"));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["isSuccess"] == true) return data["data"];
    }
    return [];
  }

  static Future<bool> addPegawai({
    required String nama,
    required String jabatan,
    required String telepon,
    required String alamat,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/addPegawai.php"),
      body: {
        "nama": nama,
        "jabatan": jabatan,
        "telepon": telepon,
        "alamat": alamat,
      },
    );
    final data = json.decode(response.body);
    return data["isSuccess"] == true;
  }

  static Future<bool> editPegawai({
    required String id,
    required String nama,
    required String jabatan,
    required String telepon,
    required String alamat,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/editPegawai.php"),
      body: {
        "id": id,
        "nama": nama,
        "jabatan": jabatan,
        "telepon": telepon,
        "alamat": alamat,
      },
    );
    final data = json.decode(response.body);
    return data["isSuccess"] == true;
  }

  static Future<bool> deletePegawai(String id) async {
    final response = await http.post(
      Uri.parse("$baseUrl/deletePegawai.php"),
      body: {"id": id},
    );
    final data = json.decode(response.body);
    return data["isSuccess"] == true;
  }

  // ================= Auth =================
  static Future<Map<String, dynamic>> register({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register.php"),
      body: {"username": username, "password": password},
    );
    return json.decode(response.body);
  }

  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      body: {"username": username, "password": password},
    );
    return json.decode(response.body);
  }
}
        