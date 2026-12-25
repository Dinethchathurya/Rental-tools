import 'package:dio/dio.dart';

enum Environment { development, staging, production }

enum Endpoint {
  login('auth/login'),
  dashboard('dashboard'),
  categories('categories'),
  tools('tools'),
  customers('customers'),
  rentals('rentals'),
  returns('returns'),
  payments('payments'),
  maintenance('maintenance'),
  reports('reports'),
  settings('settings');

  const Endpoint(this.path);
  final String path;
  String get route => '/api/v1/$path';
}

Dio apiClient(Environment env) {
  const urls = {
    Environment.development: String.fromEnvironment('DEV_URL'),
    Environment.staging: String.fromEnvironment('STAGING_URL'),
    Environment.production: String.fromEnvironment('PROD_URL'),
  };
  final url = urls[env]!;
  if (url.isEmpty) throw StateError('Missing base URL for ${env.name}');
  return Dio(
    BaseOptions(
      baseUrl: url,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
}
