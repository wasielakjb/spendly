import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/di.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/auth/screens/register/cubit/register_form_cubit.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_form_keys.dart';
import 'package:spendly/templates/form/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/form_text_field.dart';
import 'package:spendly/templates/labeled_divider.dart';

typedef _K = RegisterFormKeys;

@RoutePage()
class RegisterPage extends StatelessWidget implements AutoRouteWrapper {
  const RegisterPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterFormCubit(
        repository: inject(),
      ),
      child: this,
    );
  }

  Future<void> _navigateToLogin(BuildContext context) async {
    final hasRoute = context.router.stack.any(
      (route) => route.name == LoginRoute.name,
    );

    if (hasRoute) {
      await context.maybePop();
    } else {
      await context.pushRoute(const LoginRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<RegisterFormCubit>();
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<RegisterFormCubit, RegisterFormState>(
          listener: (context, state) {},
          builder: (context, state) => Skeletonizer(
            enabled: !state.initialized,
            child: ReactiveForm(
              formGroup: cubit.formGroup,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CustomScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  slivers: [
                    SliverAppBar(
                      pinned: true,
                      expandedHeight: kToolbarHeight + 96,
                      collapsedHeight: kToolbarHeight + 96,
                      backgroundColor: context.surface,
                      surfaceTintColor: Colors.transparent,
                      leading: BackButton(
                        onPressed: () => context.router.popUntilRouteWithName(
                          AuthRoute.name,
                        ),
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        titlePadding: const EdgeInsets.all(20),
                        title: Text(
                          l10n.registerTitle,
                          style: context.headlineLarge,
                        ),
                      ),
                    ),
                    const FormSliverGap(32),
                    FormTextField<String>(
                      formControlName: _K.username,
                      placeholder: l10n.registerUsernamePlaceholder,
                      keyboardType: TextInputType.name,
                      autofillHints: const [AutofillHints.givenName],
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.email,
                      placeholder: l10n.registerEmailPlaceholder,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.password,
                      placeholder: l10n.registerPasswordPlaceholder,
                      keyboardType: TextInputType.visiblePassword,
                      autofillHints: const [AutofillHints.password],
                      obscureText: true,
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.confirmPassword,
                      placeholder: l10n.registerConfirmPasswordPlaceholder,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                    ),
                    const FormSliverGap(32),
                    SliverToBoxAdapter(
                      child: FilledButton(
                        onPressed: cubit.submit,
                        child: Text(l10n.registerSubmit),
                      ),
                    ),
                    const FormSliverGap(48),
                    SliverToBoxAdapter(
                      child: LabeledDivider(l10n.registerContinueWithLabel),
                    ),
                    const FormSliverGap(32),
                    SliverToBoxAdapter(
                      child: Row(
                        spacing: 20,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          OutlinedButton(
                            onPressed: cubit.registerWithGoogle,
                            child: SvgPicture.asset(
                              'assets/icons/google.svg',
                              height: 24,
                            ),
                          ),
                          OutlinedButton(
                            onPressed: cubit.registerWithApple,
                            child: SvgPicture.asset(
                              'assets/icons/apple.svg',
                              height: 24,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: context.titleSmall,
                            children: [
                              TextSpan(
                                text: l10n.registerHaveAccountLabel,
                                style: TextStyle(color: context.outline),
                              ),
                              const TextSpan(text: ' '),
                              TextSpan(
                                text: l10n.registerLoginNowLabel,
                                style: TextStyle(color: context.primary),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => _navigateToLogin(context),
                              ),
                            ],
                          ),
                        ),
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
