import 'package:auto_route/auto_route.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';

@RoutePage()
class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              SvgPicture.asset('assets/personal_finance.svg'),
              const SizedBox(height: 42),
              Text(
                context.l10n.authTitle,
                style: context.displaySmall.copyWith(color: context.primary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Text(
                context.l10n.authSubtile,
                style: context.labelLarge,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              Row(
                spacing: 32,
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => context.pushRoute(const RegisterRoute()),
                      child: Text(context.l10n.authRegisterPageSubmit),
                    ),
                  ),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => context.pushRoute(const LoginRoute()),
                      child: Text(context.l10n.authLoginPageSubmit),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
