import 'package:auto_route/auto_route.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/router/app_router.gr.dart';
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: SvgPicture.asset(
                  'assets/onboarding_finance.svg',
                ),
              ),
              const SizedBox(height: 32),
              Text(
                context.l10n.authTitle,
                style: context.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                context.l10n.authSubtile,
                style: context.titleMedium,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => context.pushRoute(const LoginRoute()),
                child: Text(context.l10n.authSubmit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
