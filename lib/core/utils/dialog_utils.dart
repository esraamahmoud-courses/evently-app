import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:flutter/material.dart';

import '../extensions/context_extension.dart';

class DialogUtils {
  static Future<void> showLoading(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Row(
          children: [
            CircularProgressIndicator(),
            8.horizontalSpacing,
            Text(context.localizations.loading),
          ],
        ),
      ),
    );
  }

  static void showToast(BuildContext context, String message, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  static Future<void> showAlertDialog(
    BuildContext context, {
    String? title,
    String? content,
    String? posActionTitle,
    Future<void> Function()? posAction,
    String? negativeActionTitle,
    Future<void> Function()? negativeAction,
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: title != null ? Text(title) : null,
        content: content != null ? Text(content) : null,
        actions: [
          if (posActionTitle != null)
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                if (posAction != null) {
                  await posAction();
                }
              },
              child: Text(posActionTitle),
            ),
          if (negativeActionTitle != null)
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                if (negativeAction != null) {
                  await negativeAction();
                }
              },

              child: Text(negativeActionTitle),
            ),
        ],
      ),
    );
  }
}
