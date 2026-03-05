import 'package:moda_erp/services/api_services.dart';

class AuthService {
  final ApiServices _api = ApiServices();

  Future<bool> login(String email, String password) async {
    try {
      final response = await _api.post(
        '/api/auth/login',
        data: {
          'email': email,
          'password': password,
        });

        if(response.data['token'] != null){
          await _api.saveToken(response.data['token']);
          return true;
        }
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<bool> register(String email, String password) async {
    try {
      final response = await _api.post('/api/auth/register',
        data: {
          'email': email,
          'password': password,
        });

      return response.statusCode == 201;
    } catch (_) {
      return false;
    }
  }
  Future<void> logout() async {
    await _api.clearToken();
  }
}
