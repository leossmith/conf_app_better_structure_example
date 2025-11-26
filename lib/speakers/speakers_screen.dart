import 'dart:convert';
import 'package:conf_app_better_structure_example/commons.dart';
import 'package:conf_app_better_structure_example/models/speaker_model.dart';

import 'package:flutter/services.dart';

part 'speakers_controller.dart';

class SpeakersScreen extends StatefulWidget {
  const SpeakersScreen({super.key});

  @override
  createState() => _SpeakersScreen();
}

class _SpeakersScreen extends SpeakersController {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title: 'Speakers',
      backgroundColor: MyColors.blue,
      body: FutureBuilder<List<Speaker>>(
        future: _getSpeakers(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
              ),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final speaker = snapshot.data![index];
                return Card(
                  color: Colors.white,
                  margin: kPadd8,
                  child: Padding(
                    padding: kPadd12,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(speaker.avatar),
                        ),
                        kGap12,
                        Text(
                          speaker.name,
                          textAlign: TextAlign.center,
                          style: kSpeakerNameStyle,
                        ),
                        kGap4,
                        Text(
                          speaker.job,
                          textAlign: TextAlign.center,
                          style: kSpeakerJobStyle,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
