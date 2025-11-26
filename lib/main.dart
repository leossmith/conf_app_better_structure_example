import 'package:conf_app_better_structure_example/commons.dart';
import 'package:conf_app_better_structure_example/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Open Conf 2025 a Better App',
      theme: lightTheme,
      initialRoute: Screens.home,
      routes: {
        Screens.home: (_) => HomeScreen(),
        Screens.agenda: (_) => HomeScreen(),
        Screens.speakers: (_) => HomeScreen(),
        Screens.sponsors: (_) => HomeScreen(),
      },
    );
  }
}
