import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/auth/screens/login/cubit/login_form_cubit.dart';
import 'package:spendly/screens/auth/screens/login/form_builders/login_form_keys.dart';
import 'package:spendly/templates/form/form_text_field.dart';

typedef _K = LoginKeys;

@RoutePage()
class LoginPage extends StatelessWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginFormCubit(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<LoginFormCubit>();
    return BlocBuilder<LoginFormCubit, LoginFormState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          leading: BackButton(
            onPressed: () =>
                context.router.popUntilRouteWithName(AuthRoute.name),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
            child: Skeletonizer(
              enabled: !state.initialized,
              child: ReactiveForm(
                formGroup: cubit.formGroup,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.loginTitle,
                      style: context.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 30,
                      ),
                    ),
                    const SizedBox(height: 32),
                    FormTextField<String>(
                      formControlName: _K.email,
                      placeholder: l10n.loginEmailPlaceholder,
                    ),
                    const SizedBox(height: 12),
                    FormTextField<String>(
                      formControlName: _K.password,
                      placeholder: l10n.loginPasswordPlaceholder,
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        l10n.loginForgotPasswordLabel,
                        style: context.bodyMediumBold.copyWith(
                          color: context.primary,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                    const SizedBox(height: 32),
                    FilledButton(
                      onPressed: cubit.submit,
                      child: Text(l10n.loginSubmit),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      spacing: 12,
                      children: [
                        const Expanded(child: Divider()),
                        Text(
                          l10n.loginContinueWithLabel,
                          style: context.labelLarge.copyWith(
                            color: context.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      spacing: 8,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cubit.signInWithFacebook,
                            child: SvgPicture.asset(
                              'assets/icons/facebook.svg',
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cubit.signInWithGoogle,
                            child: SvgPicture.asset(
                              'assets/icons/google.svg',
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cubit.signInWithApple,
                            child: SvgPicture.asset(
                              'assets/icons/apple.svg',
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: context.bodyLarge,
                        children: [
                          TextSpan(text: l10n.loginNoAccountLabel),
                          const TextSpan(text: ' '),
                          TextSpan(
                            text: l10n.loginRegisterNowLabel,
                            style: context.bodyLargeBold.copyWith(
                              color: context.primary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () async {
                                final hasRoute = context.router.stack.any(
                                  (route) => route.name == RegisterRoute.name,
                                );

                                if (hasRoute) {
                                  await context.maybePop();
                                } else {
                                  await context.pushRoute(
                                    const RegisterRoute(),
                                  );
                                }
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
