import 'package:flutter/material.dart';

enum Language {
  english(name: 'English', locale: Locale('en')),
  spanish(name: 'Spanish', locale: Locale('es')),
  german(name: 'German', locale: Locale('de')),
  french(name: 'French', locale: Locale('fr'));

  const Language({required this.name, required this.locale});
  final String name;
  final Locale locale;
}
