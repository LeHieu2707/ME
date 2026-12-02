import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_config.dart';

enum SupabaseBootstrapStatus { connected, configurationError, connectionError }

class SupabaseBootstrapResult {
  const SupabaseBootstrapResult({required this.status, required this.message});

  final SupabaseBootstrapStatus status;
  final String message;
}

typedef SupabaseInitializer = Future<void> Function(
  String url,
  String clientKey,
);

class SupabaseBootstrap {
  SupabaseBootstrap({
    http.Client? httpClient,
    SupabaseInitializer? initializeClient,
  }) : _httpClient = httpClient ?? http.Client(),
       _initializeClient = initializeClient ?? _initializeSupabase;

  static const _timeout = Duration(seconds: 10);

  final http.Client _httpClient;
  final SupabaseInitializer _initializeClient;
  bool _clientInitialized = false;

  Future<SupabaseBootstrapResult> run(AppConfig config) async {
    final validationError = config.validationError;
    if (validationError != null) {
      return SupabaseBootstrapResult(
        status: SupabaseBootstrapStatus.configurationError,
        message: validationError,
      );
    }

    if (!_clientInitialized) {
      try {
        await _initializeClient(config.supabaseUrl, config.clientKey);
        _clientInitialized = true;
      } on FormatException catch (error, stackTrace) {
        _logFailure(
          'Supabase client configuration is invalid.',
          error,
          stackTrace,
        );
        return const SupabaseBootstrapResult(
          status: SupabaseBootstrapStatus.configurationError,
          message: 'Cấu hình Supabase Dev không hợp lệ.',
        );
      } on PlatformException catch (error, stackTrace) {
        _logFailure(
          'Supabase client initialization failed.',
          error,
          stackTrace,
        );
        return const SupabaseBootstrapResult(
          status: SupabaseBootstrapStatus.connectionError,
          message: 'Không thể khởi tạo Supabase client. Kiểm tra cấu hình Dev.',
        );
      }
    }

    final baseUrl = config.supabaseUrl.replaceFirst(RegExp(r'/+$'), '');
    final healthUri = Uri.parse('$baseUrl/auth/v1/health');

    try {
      final response = await _httpClient
          .get(healthUri, headers: {'apikey': config.clientKey})
          .timeout(_timeout);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return const SupabaseBootstrapResult(
          status: SupabaseBootstrapStatus.connected,
          message: 'Kết nối Supabase Dev thành công.',
        );
      }

      developer.log(
        'Supabase Dev health check returned HTTP ${response.statusCode}.',
        name: 'me.bootstrap',
      );
      return SupabaseBootstrapResult(
        status: SupabaseBootstrapStatus.connectionError,
        message:
            'Supabase Dev trả về HTTP ${response.statusCode}. Kiểm tra endpoint và client key.',
      );
    } on TimeoutException catch (error, stackTrace) {
      _logFailure('Supabase Dev health check timed out.', error, stackTrace);
      return const SupabaseBootstrapResult(
        status: SupabaseBootstrapStatus.connectionError,
        message: 'Hết thời gian chờ Supabase Dev. Kiểm tra mạng rồi thử lại.',
      );
    } on http.ClientException catch (error, stackTrace) {
      _logFailure('Supabase Dev health check failed.', error, stackTrace);
      return const SupabaseBootstrapResult(
        status: SupabaseBootstrapStatus.connectionError,
        message: 'Không kết nối được Supabase Dev. Kiểm tra cấu hình và mạng.',
      );
    } on FormatException catch (error, stackTrace) {
      _logFailure(
        'Supabase Dev health check URL is invalid.',
        error,
        stackTrace,
      );
      return const SupabaseBootstrapResult(
        status: SupabaseBootstrapStatus.configurationError,
        message: 'URL kiểm tra Supabase Dev không hợp lệ.',
      );
    }
  }

  static Future<void> _initializeSupabase(String url, String clientKey) {
    return Supabase.initialize(url: url, publishableKey: clientKey);
  }

  void _logFailure(String message, Object error, StackTrace stackTrace) {
    developer.log(
      '$message (${error.runtimeType}).',
      name: 'me.bootstrap',
      error: error.runtimeType.toString(),
      stackTrace: stackTrace,
    );
  }
}
