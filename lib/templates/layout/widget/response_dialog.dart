import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/layout/widget/expanded_row.dart';
import 'package:spendly/variables.dart';

class ResponseDialog extends StatelessWidget {
  const ResponseDialog._({
    required this.title,
    required this.message,
    required this.content,
  });

  final String title;
  final String? message;
  final List<Widget>? content;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    String? message,
    List<Widget>? content,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      requestFocus: false,
      builder: (_) => ResponseDialog._(
        title: title,
        message: message,
        content: content,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: pAll.copyWith(bottom: 0),
        child: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: context.titleMedium),
            if (message != null) Text(message!, style: context.labelLarge),
            if (content != null) ExpandedRow(spacing: 12, children: content!),
          ],
        ),
      ),
    );
  }
}
