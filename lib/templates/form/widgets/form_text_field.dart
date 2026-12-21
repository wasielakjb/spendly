import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/reactive_form_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/form/model/validation_msg_map.dart';
import 'package:spendly/variables.dart';

class FormTextField<T extends Object> extends StatefulWidget {
  FormTextField({
    required this.formControlName,
    required this.placeholder,
    this.label,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.sentences,
    this.inputFormatters = const [],
    this.autofillHints,
    this.validationMessages,
    this.maxLines = 1,
    this.wrapToSliver = true,
  }) : super(key: ValueKey(formControlName));

  final String formControlName;
  final String? label;
  final String placeholder;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter> inputFormatters;
  final List<String>? autofillHints;
  final ValidationMsgMap? validationMessages;
  final int? maxLines;
  final bool wrapToSliver;

  @override
  State<FormTextField<T>> createState() => _FormTextFieldState<T>();
}

class _FormTextFieldState<T extends Object> extends State<FormTextField<T>> {
  late final TextEditingController _controller;

  bool hideValue = true;
  bool get isObscureTextField =>
      widget.keyboardType == TextInputType.visiblePassword ||
      widget.obscureText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _sliverToBoxAdapterIfNeeded({required Widget child}) {
    if (!widget.wrapToSliver) return child;
    return SliverToBoxAdapter(
      child: Padding(
        padding: pHorizontal,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _sliverToBoxAdapterIfNeeded(
      child: Skeleton.unite(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.label != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(widget.label!, style: context.bodyLarge),
              ),
            ReactiveFormField<T, String>(
              formControlName: widget.formControlName,
              validationMessages: widget.validationMessages,
              valueAccessor: DefaultValueAccessor(),
              builder: (field) {
                final value = field.value ?? '';

                if (_controller.text != value) {
                  _controller.value = TextEditingValue(
                    text: value,
                    selection: TextSelection.collapsed(
                      offset: value.length,
                    ),
                  );
                }
                return TextField(
                  controller: _controller,
                  onChanged: field.didChange,
                  inputFormatters: widget.inputFormatters,
                  autofillHints: widget.autofillHints,
                  decoration: InputDecoration(
                    hintText: widget.placeholder,
                    errorMaxLines: 2,
                    errorText: field.errorText,
                    suffixIcon: ReactiveValueListenableBuilder<T>(
                      formControlName: widget.formControlName,
                      builder: (context, control, child) {
                        final hasValue = control.value is String
                            ? (control.value! as String).isNotEmpty
                            : control.value != null;

                        if (!hasValue) return child!;

                        final iconPassword = hideValue
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined;
                        return IconButton(
                          onPressed: () {
                            if (isObscureTextField) {
                              setState(() => hideValue = !hideValue);
                              return;
                            }
                            control.resetNoticeably();
                          },
                          icon: Icon(
                            isObscureTextField
                                ? iconPassword
                                : Icons.close_rounded,
                          ),
                        );
                      },
                      child: const SizedBox(),
                    ),
                  ),
                  style: context.bodyLarge.copyWith(fontSize: 16),
                  keyboardType: widget.keyboardType,
                  textCapitalization: widget.textCapitalization,
                  maxLines: widget.maxLines,
                  obscureText: isObscureTextField
                      ? hideValue
                      : widget.obscureText,
                  onTapOutside: (_) => FocusScope.of(context).unfocus(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
