import 'package:flutter_test/flutter_test.dart';
import 'package:me/bootstrap/app_config.dart';
import 'package:me/main.dart';

void main() {
  testWidgets('shows missing Supabase Dev configuration explicitly', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MeBootstrapApp(
        config: AppConfig(supabaseUrl: '', clientKey: ''),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Thiếu cấu hình SUPABASE_URL cho môi trường Dev.'),
      findsOneWidget,
    );
    expect(find.text('Kết nối Supabase Dev thành công.'), findsNothing);
  });
}
