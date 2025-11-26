part of 'speakers_screen.dart';

abstract class SpeakersController extends State<SpeakersScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  /// Fetches the list of speakers from the local JSON file.
  Future<List<Speaker>> _getSpeakers() async {
    final String response = await rootBundle.loadString('assets/content/speakers.json');
    final data = await json.decode(response) as List;
    return data.map((i) => Speaker.fromJson(i)).toList();
  }
}