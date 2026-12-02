class AppConfig {
  const AppConfig({required this.supabaseUrl, required this.clientKey});

  const AppConfig.fromEnvironment()
    : supabaseUrl = const String.fromEnvironment('SUPABASE_URL'),
      clientKey = const String.fromEnvironment(
        'SUPABASE_PUBLISHABLE_KEY',
        defaultValue: String.fromEnvironment('SUPABASE_ANON_KEY'),
      );

  final String supabaseUrl;
  final String clientKey;

  String? get validationError {
    if (supabaseUrl.trim().isEmpty) {
      return 'Thiếu cấu hình SUPABASE_URL cho môi trường Dev.';
    }

    final uri = Uri.tryParse(supabaseUrl);
    final isSecure = uri?.scheme == 'https';
    final isLocalHttp =
        uri?.scheme == 'http' &&
        (uri?.host == 'localhost' ||
            uri?.host == '127.0.0.1' ||
            uri?.host == '::1');

    if (uri == null || uri.host.isEmpty || (!isSecure && !isLocalHttp)) {
      return 'SUPABASE_URL phải là HTTPS hoặc địa chỉ HTTP local.';
    }

    if (clientKey.trim().isEmpty) {
      return 'Thiếu client key cho môi trường Supabase Dev.';
    }

    return null;
  }
}
