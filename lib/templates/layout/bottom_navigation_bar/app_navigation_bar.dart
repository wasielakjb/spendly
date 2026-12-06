import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.bottomCenter,
      child: Container(
        margin: const EdgeInsets.fromLTRB(28, 0, 28, 32),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          color: context.surface,
          boxShadow: [
            BoxShadow(
              color: context.onSurface.withAlpha(20),
              blurRadius: 20,
              spreadRadius: 10,
            ),
          ],
        ),
        child: const Row(
          spacing: 4,
          mainAxisSize: MainAxisSize.min,
          children: [
            _NavigationBarItem(
              routeInfo: DashboardRoute(),
              icon: Icons.home_outlined,
              selectedIcon: Icons.home,
            ),
            _NavigationBarItem(
              routeInfo: StatisticsRoute(),
              icon: Icons.pie_chart_outline,
              selectedIcon: Icons.pie_chart,
            ),
            _NavigationBarItem(
              routeInfo: WalletRoute(),
              icon: Icons.account_balance_wallet_outlined,
              selectedIcon: Icons.account_balance_wallet,
            ),
            _NavigationBarItem(
              routeInfo: ProfileRoute(),
              icon: Icons.person_outline,
              selectedIcon: Icons.person,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationBarItem extends StatelessWidget {
  const _NavigationBarItem({
    required this.routeInfo,
    required this.icon,
    required this.selectedIcon,
  });

  final PageRouteInfo routeInfo;
  final IconData icon;
  final IconData selectedIcon;

  @override
  Widget build(BuildContext context) {
    final isActive = context.router.current.name == routeInfo.routeName;
    return Expanded(
      child: Material(
        color: isActive ? context.onSurface : null,
        borderRadius: BorderRadius.circular(99),
        child: InkWell(
          onTap: isActive
              ? null
              : () => context.router.pushAndPopUntil(
                  routeInfo,
                  predicate: (route) => route.data?.name == DashboardRoute.name,
                ),
          borderRadius: BorderRadius.circular(99),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Icon(
              isActive ? selectedIcon : icon,
              color: isActive ? context.surface : context.onSurface,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}
