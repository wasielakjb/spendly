import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/form/model/validation_msg_map.dart';

class FormTextField<T extends Object> extends StatefulWidget {
  FormTextField({
    required this.formControlName,
    required this.placeholder,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.sentences,
    this.inputFormatters = const [],
    this.validationMessages,
    this.maxLines = 1,
    this.wrapToSliver = true,
  }) : super(key: ValueKey(formControlName));

  final String formControlName;
  final String placeholder;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter> inputFormatters;
  final ValidationMsgMap? validationMessages;
  final int? maxLines;
  final bool wrapToSliver;

  @override
  State<FormTextField<T>> createState() => _FormTextFieldState<T>();
}

class _FormTextFieldState<T extends Object> extends State<FormTextField<T>> {
  Widget _sliverToBoxAdapterIfNeeded({required Widget child}) {
    if (!widget.wrapToSliver) return child;
    return SliverToBoxAdapter(
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _sliverToBoxAdapterIfNeeded(
      child: Skeleton.unite(
        child: ReactiveTextField<T>(
          formControlName: widget.formControlName,
          validationMessages: widget.validationMessages,
          inputFormatters: widget.inputFormatters,
          decoration: InputDecoration(
            hintText: widget.placeholder,
            errorMaxLines: 2,
            // suffixIcon: ReactiveValueListenableBuilder<T>(
            //   formControlName: widget.formControlName,
            //   builder: (context, control, _) {
            //     if (widget.suffixBuilder != null) {
            //       return widget.suffixBuilder!.call(context, control);
            //     }

            //     final hasValue = control.value is String
            //         ? (control.value! as String).isNotEmpty
            //         : control.value != null;

            //     return hasValue
            //         ? TextFieldClearBtn(onTap: control.resetNoticeably)
            //         : const SizedBox();
            //   },
            // ),
          ),
          style: context.bodyLarge.copyWith(fontSize: 16),
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          textCapitalization: widget.textCapitalization,
          maxLines: widget.maxLines,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
        ),
      ),
    );
  }
}
