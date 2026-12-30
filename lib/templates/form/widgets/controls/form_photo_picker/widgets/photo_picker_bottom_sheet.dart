import 'package:auto_route/auto_route.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';

class PhotoPickerBottomSheet extends StatelessWidget {
  const new({super.key});

  static Future<ImageSource?> show(BuildContext context) {
    return showModalBottomSheet<ImageSource>(
      context: context,
      builder: (_) => const PhotoPickerBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            onTap: () => context.maybePop(ImageSource.gallery),
            title: const Text('Upload from gallery'),
            leading: const Icon(ReiconIcons.image),
          ),
          ListTile(
            onTap: () => context.maybePop(ImageSource.camera),
            title: const Text('Take a photo'),
            leading: const Icon(ReiconIcons.camera),
          ),
        ],
      ),
    );
  }
}
