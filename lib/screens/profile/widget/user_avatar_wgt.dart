import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/features/auth/domain/model/auth_user.dart';

class UserAvatarWidget extends StatelessWidget {
  const UserAvatarWidget({
    required this.user,
    super.key,
  });

  final AuthUser user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          elevation: 4,
          shadowColor: context.primary.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(99),
          child: Container(
            width: 100,
            height: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 3, color: context.surface),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  context.primary,
                  context.secondary,
                ],
              ),
            ),
            child: Text(
              user.username.substring(0, 1),
              style: context.titleLarge.copyWith(
                color: context.surface,
                fontSize: 42,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(user.username, style: context.headlineMedium),
        const SizedBox(height: 4),
        Text(
          user.email,
          style: context.titleSmall.copyWith(
            color: context.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}
