import 'package:flutter/material.dart';

class BoundariesScreen extends StatelessWidget {
  const BoundariesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Virtual Boundaries')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fence, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            const Text('Draw and manage geofences', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            const Text('Coming soon: interactive map boundary editor'),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Create New Boundary'),
            ),
          ],
        ),
      ),
    );
  }
}
