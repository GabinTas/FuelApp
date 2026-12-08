import 'dart:io';
import 'dart:convert';
void main() async {
  final texte = await File('assets/stations.json').readAsString();
  final decode = jsonDecode(texte) as List<dynamic>;
  final Map<String, String> enseignes = {};
  for (final station in decode) {
    enseignes[station['id_station_officiel'].toString()] =
        station['nom_normalise'];
  }
  final encode = jsonEncode(enseignes);
  await File('../assets/enseigne.json').writeAsString(encode);
}
