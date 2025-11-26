import 'dart:convert';
import 'package:conf_app_better_structure_example/commons.dart';
import 'package:conf_app_better_structure_example/models/agenda_model.dart';
import 'package:flutter/services.dart';

part 'agenda_controller.dart';

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  createState() => _AgendaScreen();
}

class _AgendaScreen extends AgendaController {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title: 'Agenda',
      backgroundColor: MyColors.blue,
      body: ListView.builder(
        itemCount: _agendaItems.length,
        itemBuilder: (context, index) {
          final item = _agendaItems[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: Padding(
              padding: kPadd16,
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: kAgendaTitleStyle),
                  Row(
                    spacing: 4,
                    children: [
                      const Icon(Icons.access_time, size: 16),
                      Text(item.time),
                    ],
                  ),
                  Text(item.description),
                  Wrap(
                    spacing: 8.0,
                    children: item.tags
                        .map(
                          (tag) => Chip(
                            label: Text(
                              tag,
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: MyColors.blue,
                            shape: const StadiumBorder(),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
