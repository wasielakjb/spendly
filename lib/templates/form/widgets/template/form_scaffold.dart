import 'package:material_ui/material_ui.dart';
import 'package:spendly/templates/form/widgets/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/layout/form_update_button.dart';

class FormScaffold extends StatelessWidget {
  const new({
    required this.title,
    required this.slivers,
    super.key,
  });

  final String title;
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: CustomScrollView(
        slivers: [
          const FormSliverGap(32),
          ...slivers,
        ],
      ),
      bottomNavigationBar: const FormUpdateButton(),
    );
  }
}
