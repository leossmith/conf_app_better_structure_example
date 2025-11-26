part of 'sponsors_screen.dart';

abstract class SponsorsController extends State<SponsorsScreen> {
  List<Sponsor> _sponsors = [];

  @override
  void initState() {
    super.initState();
    _loadSponsors();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _loadSponsors() async {
    final String jsonString = await rootBundle.loadString(
      'assets/content/sponsors.json',
    );
    final List<dynamic> jsonResponse = json.decode(jsonString);
    setState(() {
      _sponsors = jsonResponse.map((json) => Sponsor.fromJson(json)).toList();
    });
  }
}
