import 'package:coding_task/presentation/features/feeds/presentation/pages/feeds.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String feeds = '/feeds';

  static final Map<String, Widget Function(BuildContext)> _routes = {
    feeds: (context) => const Feeds(),
  };

  static Map<String, Widget Function(BuildContext)> get routes => _routes;
}
