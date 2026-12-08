import 'package:flutter/material.dart';

class CommonAlert {
  static void show({
    required BuildContext context,
    required String title,
    required String message,

    String? candelText = 'Cancel',
    String confirmText = 'OK',
    VoidCallback? onConfirm,
  }) {
    showAdaptiveDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog.adaptive(
          title: Text(title),
          content: Text(message),
          actions: [
            if (candelText != null)
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: Text(candelText),
              ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onConfirm?.call();
              },
              child: Text(confirmText),
            ),
          ],
        );
      },
    );
  }
}
