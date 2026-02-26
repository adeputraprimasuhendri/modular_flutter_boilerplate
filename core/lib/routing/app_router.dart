import 'package:core/routing/route_definition.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Map<String, WidgetBuilder> combine(List<AppRoutes> modules) {
    return {for (final m in modules) ...m};
  }
}
