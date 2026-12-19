import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';

abstract interface class SettingsButton {
  String get title;

  Widget get leading;

  Widget? get trailing;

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
  final String? value;
  final Widget? customTrailing;
  final VoidCallback? onPressed;

  @override
  final String title;

  @override
  Widget get leading => Icon(icon);

  @override
  Widget? get trailing =>
      customTrailing ??
      value.let(
        (e) => Row(
          spacing: 8,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(e),
            const Icon(ReiconIcons.arrowRight2),
          ],
        ),
      );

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
  final IconData icon;
  final String? value;
  final Widget? customTrailing;

  @override
  final String title;

  @override
  Widget get leading => Icon(icon);

  @override
  Widget get trailing =>
      customTrailing ??
      Row(
        spacing: 8,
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

class SwitchSettingsButton implements SettingsButton {
  const SwitchSettingsButton({
    required this.title,
    required this.icon,
    required this.onChanged,
    required this.value,
  });

  final IconData icon;
  final void Function(bool value)? onChanged;
  final bool value;

  @override
  final String title;

  @override
  Widget get leading => Icon(icon);

  @override
  Widget get trailing => Switch(
    padding: EdgeInsets.zero,
    value: value,
    onChanged: onChanged,
  );

  @override
  VoidCallback? onTap(BuildContext context) {
    return () => onChanged?.call(value);
  }
}
