import 'package:material_ui/material_ui.dart';
import 'package:me/bootstrap/app_config.dart';
import 'package:me/bootstrap/supabase_bootstrap.dart';

void main() {
  runApp(const MeBootstrapApp(config: AppConfig.fromEnvironment()));
}

class MeBootstrapApp extends StatefulWidget {
  const MeBootstrapApp({super.key, required this.config, this.bootstrap});

  final AppConfig config;
  final SupabaseBootstrap? bootstrap;

  @override
  State<MeBootstrapApp> createState() => _MeBootstrapAppState();
}

class _MeBootstrapAppState extends State<MeBootstrapApp> {
  late final SupabaseBootstrap _bootstrap =
      widget.bootstrap ?? SupabaseBootstrap();
  late Future<SupabaseBootstrapResult> _result;

  @override
  void initState() {
    super.initState();
    _result = _bootstrap.run(widget.config);
  }

  void _retry() {
    setState(() {
      _result = _bootstrap.run(widget.config);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ME Foundation',
      home: Scaffold(
        appBar: AppBar(title: const Text('ME')),
        body: Center(
          child: FutureBuilder<SupabaseBootstrapResult>(
            future: _result,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Đang khởi tạo và kiểm tra Supabase Dev...'),
                  ],
                );
              }

              final result = snapshot.data!;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(result.message, textAlign: TextAlign.center),
                  if (result.status != SupabaseBootstrapStatus.connected) ...[
                    const SizedBox(height: 16),
                    TextButton(onPressed: _retry, child: const Text('Thử lại')),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
