import 'package:flutter/material.dart';

/// Main body widget for the Home screen.
///
/// Keep this widget as a pure presenter — all business logic
/// stays in [HomeCubit].
class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Home — build your UI here'),
    );
  }
}
