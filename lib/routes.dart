import 'package:flutter/material.dart';
import 'package:flutter_examen/screens/detail_page.dart';
import 'package:flutter_examen/screens/home_page.dart';
import 'screens/list_page.dart';

class AppRoutes {
  static const String home = '/home';
  static const String list = '/list';
  static const String detail = '/detail';

  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const HomePage(),
        list: (context) => const ListPage(),
        detail: (context) {
          final list = ModalRoute.of(context)!.settings.arguments as List;
          final text = list[1];
          final index = list.first;
          return DetailPage(index, text);
        },
      };
}
