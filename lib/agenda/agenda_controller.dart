part of 'agenda_screen.dart';

abstract class AgendaController extends State<AgendaScreen> {
  List<AgendaItem> _agendaItems = [];

  @override
  void initState() {
    super.initState();
    _loadAgenda();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _loadAgenda() async {
    final String jsonString = await rootBundle.loadString(
      'assets/content/agenda.json',
    );
    final List<dynamic> jsonResponse = json.decode(jsonString);
    setState(() {
      _agendaItems = jsonResponse
          .map((json) => AgendaItem.fromJson(json))
          .toList();
    });
  }
}
