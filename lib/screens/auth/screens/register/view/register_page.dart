import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/di.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/auth/screens/register/cubit/register_form_cubit.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_form_keys.dart';
import 'package:spendly/templates/form/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/form_text_field.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_action.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_type.dart';
import 'package:spendly/templates/layout/response_dialog/response_dialog.dart';
import 'package:spendly/templates/layout/response_dialog/widget/response_dialog_action_wgt.dart';
import 'package:spendly/templates/layout/widget/any_button_content.dart';
import 'package:spendly/templates/layout/widget/labeled_divider.dart';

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

  Future<void> _onErrorResponse(
    BuildContext context, {
    required String message,
    required VoidCallback onTryAgain,
  }) async {
    final res = await ResponseDialog.show(
      context,
      type: ResponseDialogType.Error,
      message: message,
      content: (type) => [
        ResponseDialogActionWidget(
          type: type,
          primary: false,
          action: ResponseDialogAction.BackToCurrentScreen,
        ),
        ResponseDialogActionWidget(
          type: type,
          action: ResponseDialogAction.TryAgain,
        ),
      ],
    );

    if (!context.mounted) return;
    FocusManager.instance.primaryFocus?.unfocus();
    switch (res) {
      case ResponseDialogAction.TryAgain:
        onTryAgain.call();
      case _:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<RegisterFormCubit>();
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<RegisterFormCubit, RegisterFormState>(
          listenWhen: (previous, current) => current.isError,
          listener: (context, state) => _onErrorResponse(
            context,
            message: (state.status as ErrorRegisterFormStatus).message!,
            onTryAgain: cubit.submit,
          ),
          builder: (context, state) => Skeletonizer(
            enabled: !state.initialized,
            child: ReactiveForm(
              formGroup: cubit.formGroup,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CustomScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  slivers: [
                    const SliverAppBar(automaticallyImplyLeading: false),
                    SliverToBoxAdapter(
                      child: Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.registerTitle,
                            style: context.headlineLarge.copyWith(fontSize: 38),
                          ),
                          Text(
                            l10n.registerSubtitle,
                            style: context.titleMedium,
                          ),
                        ],
                      ),
                    ),
                    const FormSliverGap(48),
                    FormTextField<String>(
                      formControlName: _K.username,
                      placeholder: l10n.registerUsernamePlaceholder,
                      keyboardType: TextInputType.name,
                      autofillHints: const [AutofillHints.name],
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.email,
                      placeholder: l10n.registerEmailPlaceholder,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.password,
                      placeholder: l10n.registerPasswordPlaceholder,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.visiblePassword,
                      autofillHints: const [AutofillHints.newPassword],
                      obscureText: true,
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.confirmPassword,
                      placeholder: l10n.registerConfirmPasswordPlaceholder,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                    ),
                    const FormSliverGap(32),
                    SliverToBoxAdapter(
                      child: FilledButton(
                        onPressed: state.isPending ? null : cubit.submit,
                        child: AnyButtonContent(
                          text: l10n.registerSubmit,
                          pending: state.isPending,
                        ),
                      ),
                    ),
                    const FormSliverGap(48),
                    SliverToBoxAdapter(
                      child: LabeledDivider(l10n.registerContinueWithLabel),
                    ),
                    const FormSliverGap(32),
                    SliverToBoxAdapter(
                      child: Row(
                        spacing: 12,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              shape: const CircleBorder(),
                            ),
                            onPressed: cubit.registerWithGoogle,
                            child: SvgPicture.asset(
                              'assets/icons/google.svg',
                              height: 24,
                            ),
                          ),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              shape: const CircleBorder(),
                            ),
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
                                  ..onTap = context.maybePop,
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
