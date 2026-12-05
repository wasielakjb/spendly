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
import 'package:spendly/screens/auth/screens/login/cubit/login_form_cubit.dart';
import 'package:spendly/screens/auth/screens/login/form_builders/login_form_keys.dart';
import 'package:spendly/templates/any_button_content.dart';
import 'package:spendly/templates/form/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/form_text_field.dart';
import 'package:spendly/templates/labeled_divider.dart';
import 'package:spendly/templates/response_dialog/model/response_dialog_action.dart';
import 'package:spendly/templates/response_dialog/model/response_dialog_type.dart';
import 'package:spendly/templates/response_dialog/response_dialog.dart';
import 'package:spendly/templates/response_dialog/widget/response_dialog_action_wgt.dart';

typedef _K = LoginFormKeys;

@RoutePage()
class LoginPage extends StatelessWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginFormCubit(
        repository: inject(),
      ),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<LoginFormCubit>();
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<LoginFormCubit, LoginFormState>(
          listenWhen: (previous, current) => current.isError,
          listener: (context, state) async {
            final res =
                await showModalBottomSheet<ResponseDialogAction>(
                  context: context,
                  requestFocus: false,
                  builder: (_) => ResponseDialog(
                    type: ResponseDialogType.Error,
                    message: (state.status as ErrorLoginFormStatus).message!,
                    content: (type) => [
                      ResponseDialogActionWidget(
                        action: ResponseDialogAction.BackToCurrentScreen,
                        type: type,
                      ),
                      ResponseDialogActionWidget(
                        action: ResponseDialogAction.TryAgain,
                        type: type,
                        primary: false,
                      ),
                    ],
                  ),
                ) ??
                ResponseDialogAction.BackToCurrentScreen;
            if (!context.mounted) return;
            FocusManager.instance.primaryFocus?.unfocus();
            if (res == ResponseDialogAction.TryAgain) {
              await cubit.submit();
            }
          },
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
                            l10n.loginTitle,
                            style: context.headlineLarge.copyWith(fontSize: 38),
                          ),
                          Text(
                            l10n.loginSubtitle,
                            style: context.titleMedium,
                          ),
                        ],
                      ),
                    ),
                    const FormSliverGap(48),
                    FormTextField<String>(
                      formControlName: _K.email,
                      placeholder: l10n.loginEmailPlaceholder,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                    ),
                    const FormSliverGap(16),
                    FormTextField<String>(
                      formControlName: _K.password,
                      placeholder: l10n.loginPasswordPlaceholder,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.visiblePassword,
                      autofillHints: const [AutofillHints.password],
                    ),
                    const FormSliverGap(16),
                    SliverToBoxAdapter(
                      child: GestureDetector(
                        onTap: () {},
                        child: Text(
                          l10n.loginForgotPasswordLabel,
                          textAlign: TextAlign.end,
                          style: context.titleSmall.copyWith(
                            color: context.primary,
                          ),
                        ),
                      ),
                    ),
                    const FormSliverGap(32),
                    SliverToBoxAdapter(
                      child: FilledButton(
                        onPressed: state.isPending ? null : cubit.submit,
                        child: AnyButtonContent(
                          text: l10n.loginSubmit,
                          pending: state.isPending,
                        ),
                      ),
                    ),
                    const FormSliverGap(48),
                    SliverToBoxAdapter(
                      child: LabeledDivider(l10n.loginContinueWithLabel),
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
                            onPressed: cubit.signInWithGoogle,
                            child: SvgPicture.asset(
                              'assets/icons/google.svg',
                              height: 24,
                            ),
                          ),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              shape: const CircleBorder(),
                            ),
                            onPressed: cubit.signInWithApple,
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
                                text: l10n.loginNoAccountLabel,
                                style: TextStyle(color: context.outline),
                              ),
                              const TextSpan(text: ' '),
                              TextSpan(
                                text: l10n.loginRegisterNowLabel,
                                style: TextStyle(color: context.primary),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () =>
                                      context.pushRoute(const RegisterRoute()),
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
