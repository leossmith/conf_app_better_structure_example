import 'dart:convert';
import 'package:conf_app_better_structure_example/commons.dart';
import 'package:conf_app_better_structure_example/models/sponsor_model.dart';

import 'package:flutter/services.dart';

part 'sponsors_controller.dart';

class SponsorsScreen extends StatefulWidget {
  const SponsorsScreen({super.key});

  @override
  createState() => _SponsorsScreen();
}

class _SponsorsScreen extends SponsorsController {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title: 'Sponsors',
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: _sponsors.length,
        itemBuilder: (context, index) {
          final sponsor = _sponsors[index];
          return Card(
            child: Padding(
              padding: kPadd8,
              child: Image.network(sponsor.image),
            ),
          );
        },
      ),
    );
  }
}
