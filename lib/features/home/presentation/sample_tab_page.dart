import 'package:flutter/material.dart';

class SampleTabPage extends StatelessWidget {
  const SampleTabPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
