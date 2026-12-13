import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.bottomCenter,
      child: Container(
        margin: const EdgeInsets.only(bottom: 48),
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
          spacing: 32,
          mainAxisSize: MainAxisSize.min,
          children: [
            _NavigationBarItem(
              routeInfo: DashboardRoute(),
              icon: ReiconIcons.home2,
              selectedIcon: ReiconFilledIcons.home2,
            ),
            _NavigationBarItem(
              routeInfo: StatisticsRoute(),
              icon: ReiconIcons.chartPie,
              selectedIcon: ReiconFilledIcons.chartPie,
            ),
            _NavigationBarItem(
              routeInfo: WalletRoute(),
              icon: ReiconIcons.walletMoney,
              selectedIcon: ReiconFilledIcons.walletMoney,
            ),
            _NavigationBarItem(
              routeInfo: SettingsRoute(),
              icon: ReiconIcons.setting2,
              selectedIcon: ReiconFilledIcons.setting2,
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
    return Material(
      color: isActive ? context.primary : null,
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
            color: isActive
                ? context.surface
                : context.onSurface.withValues(alpha: 0.8),
            size: 28,
          ),
        ),
      ),
    );
  }
}
