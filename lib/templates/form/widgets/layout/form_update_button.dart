import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/templates/form/cubit/form_cubit.dart';
import 'package:spendly/templates/layout/widget/any_button_content.dart';
import 'package:spendly/variables.dart';

class FormUpdateButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = FormCubit.of(context);
    return BlocBuilder<FormCubit, FormCubitState<dynamic>>(
      bloc: cubit,
      builder: (context, state) => ReactiveFormConsumer(
        builder: (context, formGroup, _) => Skeleton.keep(
          child: SafeArea(
            top: false,
            child: Padding(
              padding: pHorizontal,
              child: FilledButton(
                onPressed: state.pending 
                    ? null
                    : () async {
                        await cubit.submit();
                        if (!context.mounted) return;
                        // await context.maybePop();
                      },
                child: AnyButtonContent(
                  text: 'Save Changes',
                  pending: state.pending,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
