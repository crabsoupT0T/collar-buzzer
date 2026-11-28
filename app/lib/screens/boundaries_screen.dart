import 'package:flutter/material.dart';

class BoundariesScreen extends StatelessWidget {
  const BoundariesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final boundaries = [
      {'name': 'North Pasture', 'cows': 2, 'active': true},
      {'name': 'East Boundary', 'cows': 1, 'active': true},
      {'name': 'Home Paddock', 'cows': 0, 'active': false},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Virtual Boundaries')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: boundaries.length,
        itemBuilder: (context, i) {
          final b = boundaries[i];
          return Card(
            child: ListTile(
              leading: Icon(Icons.fence, color: (b['active'] as bool) ? Colors.green : Colors.grey),
              title: Text(b['name'] as String),
              subtitle: Text('${b['cows']} cattle inside'),
              trailing: Switch(
                value: b['active'] as bool,
                onChanged: (_) {},
              ),
              onTap: () {},
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('New Boundary'),
      ),
    );
  }
}
