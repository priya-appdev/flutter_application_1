
import 'package:flutter/material.dart';

class CommonAlert {
  static void show({
    required BuildContext context,
    required String title,
    required String message,

    String candelText = 'Cancel',
    String confirmText = 'OK',
    VoidCallback? onConfirm,
  }) {
    showAdaptiveDialog(
      context: context,
      builder: (context) {
        return AlertDialog.adaptive(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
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
