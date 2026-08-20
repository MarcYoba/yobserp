import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  // 10.0.2.2 pointe vers le localhost de votre machine depuis l'émulateur Android
  static String get _baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api/login_check';
    }
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:8000/api/login_check';
    }
    return 'http://127.0.0.1:8000/api/login_check'; // Windows, macOS, iOS simulator
  }

  final _storage = const FlutterSecureStorage();

  Future<String> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        
        final token = data['token'];

        // Stocke le token de façon chiffrée
        await _storage.write(key: 'jwt_token', value: token);
        String connect = "true";
        return connect;
      }else{
        // Échec renvoyé par Symfony (ex: HTTP 401)
        String messageErreur = data['message'] ?? 'Identifiants invalides';
        return messageErreur;
      }
      
    } catch (e) {
      String error = e.toString();
      return error;
    }
  }

  // Récupérer le token pour les futures requêtes API
  Future<String?> getToken() async {
    return await _storage.read(key: 'jwt_token');
  }

  // Déconnexion
  Future<void> logout() async {
    await _storage.delete(key: 'jwt_token');
  }
}