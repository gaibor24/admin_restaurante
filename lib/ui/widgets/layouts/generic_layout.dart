import 'package:admin_app/presentation/themes/themes.dart';
import 'package:flutter/material.dart';

class GenericLayout extends StatelessWidget {
  const GenericLayout({super.key, this.body, this.title = ''});

  final String title;
  final Widget? body;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          children: [
            if (title.isNotEmpty)
              AppBar(title: Text(title, style: TextsStyle(context).appBar)),

            Expanded(child: body ?? Container()),
          ],
        ),
      ),
    );
  }
}
