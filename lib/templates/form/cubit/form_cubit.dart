import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/core/domain/model/nullable_copy.dart';
import 'package:spendly/core/domain/model/result/result_short.dart';
import 'package:spendly/core/domain/request/form_request.dart';
import 'package:spendly/extensions/future_to_result_extension.dart';
import 'package:spendly/extensions/safe_emit_mixin.dart';
import 'package:spendly/templates/form/widgets/template/form_cubit_provider.dart';

part 'form_cubit_state.dart';

abstract class FormCubit<T extends Object> extends Cubit<FormCubitState<T>>
    with SafeEmit {
  FormCubit(super.initialState) {
    unawaited(init());
  }

  static C of<C extends FormCubit>(BuildContext context) {
    return FormCubitProvider.of(context) as C;
  }

  FormGroup? _formGroup;
  FormGroup get formGroup => _formGroup ?? FormGroup({});

  Future<void> init() async {
    _formGroup = buildForm();
    emit(state.copyWith(initialized: true));
  }

  @protected
  FormGroup buildForm();

  @protected
  FormRequest mapBeforeSubmit();

  @protected
  Future<dynamic> sendForm(covariant FormRequest request);

  Future<void> submit() async {
    formGroup.markAllAsTouched();
    if (formGroup.invalid) return;

    emit(state.copyWith(pending: true));
    try {
      final request = mapBeforeSubmit();
      final response = await sendForm(request).asResult();

      if (response.isSuccess) {
        formGroup
          ..markAsPristine()
          ..markAsUntouched();
      }

      emitSafely(state.copyWith(result: () => response));
    } finally {
      emitSafely(state.copyWith(pending: false));
    }
  }

  void reset() {
    formGroup.reset(value: {});
    emit(state.copyWith(pending: false));
  }
}
