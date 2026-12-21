import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/variables.dart';

class AuthUserInfoWidget extends StatelessWidget {
  const AuthUserInfoWidget({
    required this.user,
    required this.editRoute,
    this.padding,
    super.key,
  });

  final EdgeInsetsGeometry? padding;
  final PageRouteInfo editRoute;
  final UserResource user;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: shadowXs,
        ),
        child: Material(
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            onTap: () => context.pushRoute(editRoute),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: pAll,
              child: Row(
                spacing: 16,
                children: [
                  Skeleton.leaf(
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: context.primary,
                      child: Icon(
                        ReiconIcons.user4,
                        color: context.surface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.username, style: context.titleLarge),
                        Text(user.email, style: context.labelLarge),
                      ],
                    ),
                  ),
                  Icon(
                    ReiconFilledIcons.verify,
                    color: context.primary,
                    size: 28,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
