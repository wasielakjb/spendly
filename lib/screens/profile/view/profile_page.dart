import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/notifiers/auth_user_notifier.dart';
import 'package:spendly/features/auth/domain/model/auth_user.dart';
import 'package:spendly/screens/profile/widget/user_avatar_wgt.dart';
import 'package:spendly/templates/layout/bottom_navigation_bar/app_scaffold.dart';

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        physics: const ClampingScrollPhysics(),
        children: [
          UserAvatarWidget(
            user: context.select<AuthUserNotifier, AuthUser>(
              (res) => res.value!,
            ),
          ),
        ],
      ),
    );
  }
}
