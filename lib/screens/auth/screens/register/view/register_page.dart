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
import 'package:spendly/screens/auth/screens/register/cubit/register_form_cubit.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_form_keys.dart';
import 'package:spendly/templates/form/widgets/form_text_field.dart';

typedef _K = RegisterFormKeys;

@RoutePage()
class RegisterPage extends StatelessWidget implements AutoRouteWrapper {
  const RegisterPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterFormCubit(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<RegisterFormCubit>();
    return BlocBuilder<RegisterFormCubit, RegisterFormState>(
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
                      l10n.registerTitle,
                      style: context.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 30,
                      ),
                    ),
                    const SizedBox(height: 32),
                    FormTextField<String>(
                      formControlName: _K.username,
                      placeholder: l10n.registerUsernamePlaceholder,
                    ),
                    const SizedBox(height: 12),
                    FormTextField<String>(
                      formControlName: _K.email,
                      placeholder: l10n.registerEmailPlaceholder,
                    ),
                    const SizedBox(height: 12),
                    FormTextField<String>(
                      formControlName: _K.password,
                      placeholder: l10n.registerPasswordPlaceholder,
                    ),
                    const SizedBox(height: 12),
                    FormTextField<String>(
                      formControlName: _K.confirmPassword,
                      placeholder: l10n.registerConfirmPasswordPlaceholder,
                    ),
                    const SizedBox(height: 32),
                    FilledButton(
                      onPressed: cubit.submit,
                      child: Text(l10n.registerSubmit),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      spacing: 12,
                      children: [
                        const Expanded(child: Divider()),
                        Text(
                          l10n.registerContinueWithLabel,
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
                            onPressed: cubit.registerWithFacebook,
                            child: SvgPicture.asset(
                              'assets/icons/facebook.svg',
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cubit.registerWithGoogle,
                            child: SvgPicture.asset(
                              'assets/icons/google.svg',
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cubit.registerWithApple,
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
                          TextSpan(text: l10n.registerHaveAccountLabel),
                          const TextSpan(text: ' '),
                          TextSpan(
                            text: l10n.registerLoginNowLabel,
                            style: context.bodyLargeBold.copyWith(
                              color: context.primary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () async {
                                final hasRoute = context.router.stack.any(
                                  (route) => route.name == LoginRoute.name,
                                );

                                if (hasRoute) {
                                  await context.maybePop();
                                } else {
                                  await context.pushRoute(const LoginRoute());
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
