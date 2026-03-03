import 'package:flutter/material.dart';

class NavigationPageDefault extends StatelessWidget {
  const NavigationPageDefault({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Pagina no encontrada',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
