import 'package:flutter/material.dart';
import '../models/cattle.dart';

class CattleDetailsScreen extends StatelessWidget {
  final Cattle cattle;

  const CattleDetailsScreen({super.key, required this.cattle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(cattle.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Text(cattle.name[0], style: const TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(height: 16),
            Center(child: Text(cattle.tag, style: Theme.of(context).textTheme.titleLarge)),
            const SizedBox(height: 24),
            _infoRow('Status', cattle.status),
            _infoRow('Activity', cattle.activity),
            _infoRow('Temperature', '${cattle.temperature}°C'),
            _infoRow('Battery', '${cattle.battery}%'),
            _infoRow('Location', '${cattle.latitude.toStringAsFixed(4)}, ${cattle.longitude.toStringAsFixed(4)}'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text('View on Map'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }
}
