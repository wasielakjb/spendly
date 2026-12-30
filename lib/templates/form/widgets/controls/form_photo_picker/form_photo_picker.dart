import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/templates/form/model/validation_msg_map.dart';
import 'package:spendly/templates/form/widgets/controls/form_photo_picker/widgets/photo_picker_bottom_sheet.dart';
import 'package:spendly/templates/form/widgets/layout/form_wrap_with_sliver.dart';
import 'package:spendly/templates/layout/widget/error_text.dart';
import 'package:spendly/templates/layout/widget/response_dialog.dart';

class FormPhotoPicker extends StatefulWidget {
  new({
    required this.formControlName,
    required this.placeholder,
    this.validationMessages,
    this.wrapToSliver = true,
  }) : super(key: ValueKey(formControlName));

  final String formControlName;
  final ValidationMsgMap? validationMessages;
  final Widget placeholder;
  final bool wrapToSliver;

  @override
  State<FormPhotoPicker> createState() => _FormPhotoPickerState();
}

class _FormPhotoPickerState extends State<FormPhotoPicker> {
  bool isPickeActive = false;

  Future<String?> pickImage(ImageSource source) async {
    final permission = source == ImageSource.camera
        ? Permission.camera
        : Permission.photos;
    final status = await permission.request();

    if (status.isGranted || status.isLimited) {
      return (await ImagePicker().pickImage(source: source))?.path;
    }

    if (!context.mounted) return null;
    await permissionDialog(source);
    return null;
  }

  Future<void> permissionDialog(ImageSource source) {
    return ResponseDialog.show<void>(
      context,
      title: source == ImageSource.camera
          ? 'Camera permission required'
          : 'Photo library permission required',
      message: source == ImageSource.camera
          ? 'Please allow camera access in your device settings to take a profile photo.'
          : 'Please allow photo library access in your device settings to select a profile photo.',
      content: [
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: context.surfaceContainerHigh,
            foregroundColor: context.onSurface,
          ),
          onPressed: context.maybePop,
          child: const Text('Cancel'),
        ),
        const FilledButton(
          onPressed: openAppSettings,
          child: Text('Settings'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormWrapWithSliver(
      wrapContent: widget.wrapToSliver,
      child: Skeleton.unite(
        child: ReactiveFormField<String, String>(
          formControlName: widget.formControlName,
          validationMessages: widget.validationMessages,
          builder: (field) => Column(
            children: [
              Material(
                clipBehavior: Clip.antiAlias,
                color: context.surfaceContainer,
                shape: CircleBorder(
                  side: BorderSide(
                    width: isPickeActive ? 2 : 1,
                    color: isPickeActive
                        ? context.primary
                        : field.errorText != null
                        ? context.error
                        : Colors.transparent,
                  ),
                ),
                child: InkWell(
                  onTap: () async {
                    setState(() => isPickeActive = true);
                    try {
                      final source = await PhotoPickerBottomSheet.show(context);
                      if (source == null || !context.mounted) return;

                      final res = await pickImage(source);
                      if (res == null) return;
                      field.didChange(res);
                    } finally {
                      setState(() => isPickeActive = false);
                    }
                  },
                  child: SizedBox(
                    height: 128,
                    width: 128,
                    child: field.value.letOrElse(
                      (value) => Image.file(
                        File(value),
                        fit: BoxFit.cover,
                      ),
                      orElse: IconTheme(
                        data: IconThemeData(
                          color: context.outline,
                          size: 52,
                        ),
                        child: widget.placeholder,
                      ),
                    ),
                  ),
                ),
              ),
              if (field.errorText != null)
                ErrorText(
                  padding: const EdgeInsets.only(top: 2),
                  text: field.errorText!,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
