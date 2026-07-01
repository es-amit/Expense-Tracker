import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../constants/app_strings.dart';

/// Bottom sheet that lets the user pick camera or gallery.
class WidgetImageSourcePicker extends StatelessWidget {
  const WidgetImageSourcePicker({super.key, required this.onSourceSelected});

  final ValueChanged<ImageSource> onSourceSelected;

  static Future<void> show(
    BuildContext context, {
    required ValueChanged<ImageSource> onSourceSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: .vertical(top: .circular(20)),
      ),
      builder: (_) =>
          WidgetImageSourcePicker(onSourceSelected: onSourceSelected),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const .symmetric(vertical: 16, horizontal: 24),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            Text(
              AppStrings.chooseImageSource,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: .w600),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _SourceTile(
                    icon: Icons.camera_alt_outlined,
                    label: AppStrings.camera,
                    onTap: () {
                      context.pop();
                      onSourceSelected(.camera);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SourceTile(
                    icon: Icons.photo_library_outlined,
                    label: AppStrings.gallery,
                    onTap: () {
                      context.pop();
                      onSourceSelected(.gallery);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SourceTile extends StatelessWidget {
  const _SourceTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: .circular(12),
      child: Container(
        padding: const .symmetric(vertical: 20),
        decoration: BoxDecoration(
          border: .all(color: theme.colorScheme.outline.withValues(alpha: 0.3)),
          borderRadius: .circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: theme.colorScheme.primary),
            const SizedBox(height: 8),
            Text(label, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
