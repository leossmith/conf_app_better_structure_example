import 'package:conf_app_better_structure_example/commons.dart';

class CustomScaffold extends StatelessWidget {
  CustomScaffold({
    super.key,
    required this.title,
    required this.body,
    this.backgroundColor = MyColors.white,
  });

  final String title;
  final Widget body;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      drawer: const AppDrawer(),
      appBar: AppBar(title: Text(title)),
      backgroundColor: backgroundColor,
      body: body,
    );
  }
}
