import 'package:dio/dio.dart';

/// Raw HTTP layer for the Home feature.
/// This class talks directly to the API — no business logic here.
///
/// Inject [Dio] via your DI container (get_it / injectable).
class HomeService {
  HomeService(this._dio);

  final Dio _dio;

  // TODO: replace with real endpoints
  Future<Response<dynamic>> fetchHomeData() {
    return _dio.get('/home');
  }
}
