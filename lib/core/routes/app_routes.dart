import 'package:material_ui/material_ui.dart';
import '../../view/screens/details_screen.dart';
import '../../view/screens/home_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String details = '/details';

  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const HomeScreen(),
        details: (context) => const DetailsScreen(),
      };
}