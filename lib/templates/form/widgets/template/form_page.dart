import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/templates/form/cubit/form_cubit.dart';
import 'package:spendly/templates/form/widgets/template/form_cubit_provider.dart';
import 'package:spendly/templates/form/widgets/template/form_validation_messages.dart';
import 'package:spendly/templates/layout/widget/response_dialog.dart';

class FormPage<C extends FormCubit> extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  Future<void> onSuccessResponse(BuildContext context) async {}

  Future<void> onErrorResponse(BuildContext context) async {}

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<C>();
    return FormCubitProvider(
      cubit: cubit,
      child: BlocListener<C, FormCubitState<Object>>(
        listenWhen: (prev, curr) => prev.result == null && curr.result != null,
        listener: (context, state) async {
          if (state.result?.isSuccess ?? false) {
            await onSuccessResponse(context);
            return;
          }
          await onErrorResponse(context);
        },
        child: BlocBuilder<C, FormCubitState<Object>>(
          buildWhen: (prev, curr) =>
              !prev.initialized && curr.initialized ||
              prev.pending != curr.pending,
          builder: (context, state) => Skeletonizer(
            enabled: !state.initialized,
            child: FormValidationMessages(
              child: ReactiveForm(
                canPop: (formGroup) => formGroup.pristine,
                formGroup: cubit.formGroup,
                onPopInvokedWithResult: (_, didPop, _) async {
                  if (didPop) return;

                  final res = await ResponseDialog.show<bool>(
                    context,
                    title: 'Are you sure?',
                    content: [
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: context.surfaceContainerHighest,
                          foregroundColor: context.outline,
                        ),
                        onPressed: () => context.maybePop(false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => context.maybePop(true),
                        child: const Text('Confirm'),
                      ),
                    ],
                  );

                  if ((res ?? false) && context.mounted) {
                    cubit.reset();
                    await context.maybePop();
                  }
                },
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
