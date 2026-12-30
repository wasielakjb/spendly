import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/router/app_router.gr.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FilledButton(
          onPressed: () => context.pushRoute(UserRoute()),
          child: null,
        ),
      ),
    );
  }
}
