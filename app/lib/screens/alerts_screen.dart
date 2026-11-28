import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/app_state.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final alerts = state.alerts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts'),
        actions: [
          if (alerts.any((a) => !a.isRead))
            TextButton(
              onPressed: () {
                for (final a in alerts) {
                  if (!a.isRead) state.markAlertRead(a.id);
                }
              },
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: alerts.isEmpty
          ? const Center(child: Text('All clear — no alerts'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final a = alerts[index];
                final isHigh = a.severity == 'High';
                return Dismissible(
                  key: Key(a.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => state.dismissAlert(a.id),
                  child: Card(
                    color: a.isRead ? null : Colors.orange.shade50,
                    child: ListTile(
                      leading: Icon(
                        isHigh ? Icons.warning_amber_rounded : Icons.info_outline,
                        color: isHigh ? Colors.red : Colors.orange,
                      ),
                      title: Text(a.type, style: TextStyle(fontWeight: a.isRead ? FontWeight.normal : FontWeight.bold)),
                      subtitle: Text('${a.cattleName}: ${a.message}'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(DateFormat('HH:mm').format(a.time), style: const TextStyle(fontSize: 12)),
                          if (!a.isRead) const Icon(Icons.circle, size: 8, color: Colors.blue),
                        ],
                      ),
                      onTap: () => state.markAlertRead(a.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
