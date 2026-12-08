import 'package:flutter/material.dart';
import '../models/station.dart';

const couleursCarburants = {
  'gazole': Color(0xFFF5C400),
  'sp95': Color(0xFF2E9E45),
  'e10': Color(0xFF7AC143),
  'sp98': Color(0xFF00703C),
  'e85': Color(0xFF0072BC),
  'gplc': Color(0xFFF28C28),
};

class StationDetailScreen extends StatelessWidget {
  const StationDetailScreen({super.key, required this.station});
  final Station station;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              station.branding,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(station.adresse, style: const TextStyle(fontSize: 13)),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: station.tousLesCarburants.length,
        itemBuilder: (context, index) {
          final carburant = station.tousLesCarburants[index];
          return ListTile(
            title: Text(carburant.nom),
            subtitle: carburant.ruptureType != null
                ? Text('Rupture (${carburant.ruptureType})',style: TextStyle(color: Colors.white),)
                : null,
            trailing: Text(
              carburant.prix != null
                  ? '${carburant.prix!.toStringAsFixed(3)} €'
                  : 'N/A',
            ),
            tileColor: couleursCarburants[carburant.nom],
          );
        },
      ),
    );
  }
}
