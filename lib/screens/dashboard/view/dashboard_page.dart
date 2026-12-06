import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/di.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/templates/layout/bottom_navigation_bar/app_scaffold.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () async {
              final repo = inject<AuthRepository>();
              await repo.logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: const Center(
        child: Text('DashboardPage'),
      ),
    );
  }
}
