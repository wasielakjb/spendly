import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/di.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/auth/screens/forgot_password/cubit/forgot_password_form_cubit.dart';
import 'package:spendly/screens/auth/screens/forgot_password/form_builders/forgot_password_form_keys.dart';
import 'package:spendly/templates/form/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/form_text_field.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_action.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_type.dart';
import 'package:spendly/templates/layout/response_dialog/response_dialog.dart';
import 'package:spendly/templates/layout/response_dialog/widget/response_dialog_action_wgt.dart';
import 'package:spendly/templates/layout/widget/any_button_content.dart';

typedef _K = ForgotPasswordFormKeys;

@RoutePage()
class ForgotPasswordPage extends StatelessWidget implements AutoRouteWrapper {
  const ForgotPasswordPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => ForgotPasswordFormCubit(
        repository: inject(),
      ),
      child: this,
    );
  }

  Future<void> _onSuccessResponse(
    BuildContext context, {
    required String message,
  }) async {
    final res = await ResponseDialog.show(
      context,
      type: ResponseDialogType.Success,
      message: message,
      content: (type) => [
        ResponseDialogActionWidget(
          type: type,
          action: ResponseDialogAction.PopToPreviousScreen,
          text: context.l10n.forgotPasswordSuccessResponseBackPreviousScreen,
        ),
      ],
    );

    if (!context.mounted) return;
    FocusManager.instance.primaryFocus?.unfocus();
    switch (res) {
      case ResponseDialogAction.PopToPreviousScreen:
        WidgetsBinding.instance.addPostFrameCallback((_) => context.maybePop());
      case _:
        break;
    }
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
    final cubit = context.read<ForgotPasswordFormCubit>();
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<ForgotPasswordFormCubit, ForgotPasswordFormState>(
          listenWhen: (_, current) => current.isError || current.isSuccess,
          listener: (context, state) async {
            if (state.isSuccess) {
              await _onSuccessResponse(
                context,
                message: l10n.forgotPasswordSuccessResponseMessage,
              );
            } else {
              await _onErrorResponse(
                context,
                message:
                    (state.status as ErrorForgotPasswordFormStatus).message!,
                onTryAgain: cubit.submit,
              );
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
                            l10n.forgotPasswordTitle,
                            style: context.headlineLarge.copyWith(
                              fontSize: 38,
                            ),
                          ),
                          Text(
                            l10n.forgotPasswordSubtitle,
                            style: context.titleMedium,
                          ),
                        ],
                      ),
                    ),
                    const FormSliverGap(48),
                    FormTextField<String>(
                      formControlName: _K.email,
                      placeholder: l10n.forgotPasswordEmailPlaceholder,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                    ),
                    const FormSliverGap(32),
                    SliverToBoxAdapter(
                      child: FilledButton(
                        onPressed: state.isPending ? null : cubit.submit,
                        child: AnyButtonContent(
                          text: l10n.forgotPasswordSubmit,
                          pending: state.isPending,
                        ),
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
                                text: l10n.forgotPasswordRememberPasswordLabel,
                                style: TextStyle(color: context.outline),
                              ),
                              const TextSpan(text: ' '),
                              TextSpan(
                                text: l10n.forgotPasswordLoginLabel,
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
