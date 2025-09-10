import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// BASE URL desde --dart-define, con fallback.
/// Android emulador: http://10.0.2.2:8080
/// Web/Windows/iOS sim: http://localhost:8080
final dioProvider = Provider<Dio>((ref) {
  final base = const String.fromEnvironment('API_BASE', defaultValue: 'http://localhost:8080');
  final dio = Dio(BaseOptions(baseUrl: base));
  // timeouts razonables
  dio.options.connectTimeout = const Duration(seconds: 6);
  dio.options.receiveTimeout = const Duration(seconds: 6);
  return dio;
});
