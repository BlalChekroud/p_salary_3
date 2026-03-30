import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:p_salary_3/providers/settings_provider.dart';

Future<bool> showConfirmDelete(BuildContext context, WidgetRef ref) async {
  final s = ref.read(sProvider);
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(s.get('delete')),
      content: Text(s.get('confirm_delete')),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(s.get('cancel')),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: Text(s.get('delete')),
        ),
      ],
    ),
  );
  return result ?? false;
}
