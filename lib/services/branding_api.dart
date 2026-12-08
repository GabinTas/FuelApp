import 'dart:convert';
import 'package:flutter/services.dart';

class GetBranding {
  static Map<String, dynamic>? _enseignes;
  static  Future<Map<String, dynamic>> load() async{
    if (_enseignes != null) {
      return _enseignes!;
      } else {
        final texte = await rootBundle.loadString('assets/enseigne.json');
        final decode = jsonDecode(texte) as Map<String, dynamic>;
        _enseignes = decode;
        return _enseignes!;
      }
  }
}