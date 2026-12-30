import 'package:material_ui/material_ui.dart';
import 'package:spendly/templates/form/cubit/form_cubit.dart';

class FormCubitProvider extends InheritedWidget {
  const FormCubitProvider({
    required this.cubit,
    required super.child,
    super.key,
  });

  final FormCubit cubit;

  static FormCubit of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<FormCubitProvider>();
    assert(provider != null, 'FormCubitProvider not found in context');
    return provider!.cubit;
  }

  @override
  bool updateShouldNotify(FormCubitProvider oldWidget) {
    return cubit != oldWidget.cubit;
  }
}
