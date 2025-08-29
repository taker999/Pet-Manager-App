import 'dart:convert';
import 'dart:developer';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class ApiService {
  // Backend URL
  // Android emulator: http://10.0.2.2:8000
  // iOS simulator: http://127.0.0.1:8000
  // Physical device: http://<LAN-IP>:8000
  static const String baseUrl = 'http://10.0.2.2:8000';
  static final _box = GetStorage();

  static String? get token => _box.read('token');

  static set token(String? v) => _box.write('token', v);

  static Map<String, String> _headers({bool auth = false}) => {
    'Content-Type': 'application/json',
    if (auth && token != null) 'Authorization': 'Bearer $token',
  };

  static Future<String> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: _headers(),
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (res.statusCode == 200) {
      log(res.body);
      final t = jsonDecode(res.body)['access_token'] as String;
      token = t;
      return t;
    }
    throw Exception(_errorFromRes(res));
  }

  static Future<void> register(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: _headers(),
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (res.statusCode != 201) {
      throw Exception(_errorFromRes(res));
    }
  }

  static Future<List<Map<String, dynamic>>> fetchPets() async {
    final res = await http.get(
      Uri.parse('$baseUrl/pets/'),
      headers: _headers(auth: true),
    );
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body) as List;
      return data.cast<Map<String, dynamic>>();
    }
    throw Exception(_errorFromRes(res));
  }

  static Future<void> addPet({
    required String name,
    required String type,
    int? age,
    String? notes,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/pets/'),
      headers: _headers(auth: true),
      body: jsonEncode({
        'name': name,
        'type': type,
        'age': age,
        'notes': notes,
      }),
    );
    if (res.statusCode != 201) {
      throw Exception(_errorFromRes(res));
    }
  }

  static String _errorFromRes(http.Response res) {
    try {
      final m = jsonDecode(res.body);
      return m['detail']?.toString() ?? 'Error ${res.statusCode}';
    } catch (_) {
      return 'Error ${res.statusCode}';
    }
  }
}
