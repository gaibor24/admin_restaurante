import 'package:flutter/material.dart';

import '../widgets/dialogs/dialog_loading.dart';

class DialogUtils {
  static Future<void> dialogLoading(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) {
        return const DialogLoading();
      },
    );
  }
}
