import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';

abstract interface class SettingsButton {
  String get title;

  Widget get leading;

  Widget get trailing;

  VoidCallback? onTap(BuildContext context);
}

class RegularSettingsButton implements SettingsButton {
  const RegularSettingsButton({
    required this.title,
    required this.icon,
    this.customTrailing,
    this.value,
    this.onPressed,
  });

  final IconData icon;
  final Widget? customTrailing;
  final String? value;

  @override
  final String title;

  @override
  Widget get leading => Icon(icon);

  @override
  Widget get trailing =>
      customTrailing ??
      Row(
        spacing: 4,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) Text(value!),
          const Icon(ReiconIcons.arrowRight2),
        ],
      );

  final VoidCallback? onPressed;

  @override
  VoidCallback? onTap(BuildContext context) => onPressed;
}

class RouteSettingsButton implements SettingsButton {
  const RouteSettingsButton({
    required this.route,
    required this.title,
    required this.icon,
    this.customTrailing,
    this.value,
  });

  final PageRouteInfo route;

  @override
  final String title;

  final IconData icon;

  final String? value;

  final Widget? customTrailing;

  @override
  Widget get leading => Icon(icon);

  @override
  Widget get trailing =>
      customTrailing ??
      Row(
        spacing: 4,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null) Text(value!),
          const Icon(ReiconIcons.arrowRight2),
        ],
      );

  @override
  VoidCallback? onTap(BuildContext context) {
    return () => context.pushRoute(route);
  }
}
