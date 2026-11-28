import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/app_state.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = context.watch<AppState>().alerts;

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: alerts.isEmpty
          ? const Center(child: Text('No alerts'))
          : ListView.builder(
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final a = alerts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Icon(
                      a.severity == 'High' ? Icons.warning_amber : Icons.info,
                      color: a.severity == 'High' ? Colors.red : Colors.orange,
                    ),
                    title: Text(a.type),
                    subtitle: Text('${a.cattleName}: ${a.message}'),
                    trailing: Text(
                      DateFormat('HH:mm').format(a.time),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
