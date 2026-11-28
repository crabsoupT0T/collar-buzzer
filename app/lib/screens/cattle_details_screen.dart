import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/cattle.dart';

class CattleDetailsScreen extends StatelessWidget {
  final Cattle cattle;

  const CattleDetailsScreen({super.key, required this.cattle});

  @override
  Widget build(BuildContext context) {
    final isAlert = cattle.status == 'Alert';

    return Scaffold(
      appBar: AppBar(title: Text(cattle.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: isAlert ? Colors.orange.shade100 : Colors.green.shade100,
              child: Text(cattle.name[0], style: const TextStyle(fontSize: 36)),
            ),
            const SizedBox(height: 12),
            Text(cattle.name, style: Theme.of(context).textTheme.headlineSmall),
            Text(cattle.tag, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey)),
            const SizedBox(height: 24),

            _statCard('Status', cattle.status, isAlert ? Colors.orange : Colors.green),
            _statCard('Activity', cattle.activity, Colors.blue),
            _statCard('Temperature', '${cattle.temperature}°C', Colors.redAccent),
            _statCard('Battery', '${cattle.battery}%', cattle.battery > 30 ? Colors.green : Colors.orange),
            _statCard('Last Seen', DateFormat('HH:mm, d MMM').format(cattle.lastSeen), Colors.grey),
            _statCard('Location', '${cattle.latitude.toStringAsFixed(4)}, ${cattle.longitude.toStringAsFixed(4)}', Colors.indigo),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.map),
                label: const Text('Show on Map'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.history),
                label: const Text('Location History'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.15), child: Icon(Icons.info_outline, color: color, size: 20)),
        title: Text(label),
        trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}
