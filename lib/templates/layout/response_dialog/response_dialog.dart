import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_action.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_type.dart';

class ResponseDialog extends StatelessWidget {
  const ResponseDialog._({
    required this.type,
    required this.message,
    required this.content,
  });

  final ResponseDialogType type;
  final String message;
  final List<Widget>? Function(ResponseDialogType)? content;

  static Future<ResponseDialogAction?> show(
    BuildContext context, {
    required ResponseDialogType type,
    required String message,
    required List<Widget>? Function(ResponseDialogType)? content,
  }) {
    return showModalBottomSheet<ResponseDialogAction>(
      context: context,
      requestFocus: false,
      builder: (_) => ResponseDialog._(
        type: type,
        message: message,
        content: content,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: type.resolveColor(context).withValues(alpha: 0.1),
                ),
                child: Icon(
                  type.resolveIcon,
                  color: type.resolveColor(context),
                  size: 32,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                type.resolveName(context.l10n),
                style: context.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                message,
                style: context.bodyLarge,
                textAlign: TextAlign.center,
              ),
              if (content != null)
                Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: Row(
                    spacing: 20,
                    children: content!
                        .call(type)!
                        .map((e) => Expanded(child: e))
                        .toList(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
