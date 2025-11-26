import 'package:conf_app_better_structure_example/commons.dart';


ThemeData get lightTheme {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: MyColors.blue),
    appBarTheme: AppBarThemeData(
      backgroundColor: MyColors.blue,
      foregroundColor: MyColors.white,
    ),
    useMaterial3: true,
  );
}