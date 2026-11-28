import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'cattle_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cattle = context.watch<AppState>().cattleList;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Tracking'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.green.shade50,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map, size: 64, color: Colors.green),
                    SizedBox(height: 8),
                    Text('Google Maps View', style: TextStyle(fontSize: 18)),
                    Text('Cattle markers will appear here', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: ListView.builder(
              itemCount: cattle.length,
              itemBuilder: (context, index) {
                final c = cattle[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: c.status == 'Safe' ? Colors.green : Colors.orange,
                    child: Text(c.name[0]),
                  ),
                  title: Text(c.name),
                  subtitle: Text('${c.tag} • ${c.activity} • ${c.battery}%'),
                  trailing: Icon(
                    c.status == 'Safe' ? Icons.check_circle : Icons.warning,
                    color: c.status == 'Safe' ? Colors.green : Colors.orange,
                  ),
                  onTap: () {
                    context.read<AppState>().selectCattle(c.id);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CattleDetailsScreen(cattle: c)),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
