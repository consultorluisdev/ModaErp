import 'package:moda_erp/services/api_services.dart';

class AuthService {
  final _api = ApiServices();

  Future<bool> login(String email, String password) async {
    try {
      final res = await _api.post('/api/auth/login', data: {
        'email': email,
        'password': password,
      });
      if (res.data['id'] != null) {
        // Aqui você pode salvar token se tiver JWT
        // await _api.saveToken(res.data['token']);
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
