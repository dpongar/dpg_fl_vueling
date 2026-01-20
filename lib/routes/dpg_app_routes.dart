import 'package:flutter/material.dart';
import 'package:dpg_fl_vueling/models/dpg_menu_options.dart';
import 'package:dpg_fl_vueling/screens/dpg_screens.dart';

class AppRoutes {
  static const initialRoute = 'home';
  static final menuOptions = <MenuOption>[
    MenuOption(
      route: 'home',
      icon: Icons.home,
      name: 'Home',
      screen: const DpgHomeScreen(),
    ),
    MenuOption(
      route: 'register',
      icon: Icons.person_add,
      name: 'Registro',
      screen: const DpgRegisterScreen(),
    ),
    MenuOption(
      route: 'listview',
      icon: Icons.list,
      name: 'Listview',
      screen: const DpgListviewScreen(),
    ),
      MenuOption(
      route: 'atracciones',
      icon: Icons.attractions,
      name: 'Atracciones',
      screen: const DpgAtraccionesScreen(),
    ),
    
    MenuOption(
      route: 'espacios',
      icon: Icons.museum,
      name: 'Espacios',
      screen: const DpgEspaciosScreen(),
    ),
  ];

  static Map<String, Widget Function(BuildContext)> getAppRoutes() {
    final Map<String, Widget Function(BuildContext)> appRoutes = {};
    for (final option in menuOptions) {
      appRoutes.addAll({option.route: (BuildContext context) => option.screen});
    }
    return appRoutes;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => const DpgHomeScreen());
  }
}
