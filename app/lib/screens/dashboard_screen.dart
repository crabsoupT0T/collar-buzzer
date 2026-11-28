import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/app_state.dart';
import 'cattle_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final cattle = state.filteredCattle;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gopala Live'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Search + Filters
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search cattle or tag...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    isDense: true,
                  ),
                  onChanged: state.setSearch,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _filterChip(context, 'All', state),
                    const SizedBox(width: 8),
                    _filterChip(context, 'Safe', state),
                    const SizedBox(width: 8),
                    _filterChip(context, 'Alert', state),
                  ],
                ),
              ],
            ),
          ),

          // Map placeholder
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map_outlined, size: 56, color: Colors.green),
                    SizedBox(height: 8),
                    Text('Live Map', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    Text('Cattle markers & geofences', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ),

          // Cattle list
          Expanded(
            flex: 2,
            child: cattle.isEmpty
                ? const Center(child: Text('No cattle match filters'))
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: cattle.length,
                    itemBuilder: (context, index) {
                      final c = cattle[index];
                      final isAlert = c.status == 'Alert';
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isAlert ? Colors.orange.shade100 : Colors.green.shade100,
                            child: Text(c.name[0], style: TextStyle(color: isAlert ? Colors.orange : Colors.green)),
                          ),
                          title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('${c.tag} • ${c.activity} • ${c.battery}%'),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Icon(isAlert ? Icons.warning_amber : Icons.check_circle, color: isAlert ? Colors.orange : Colors.green, size: 20),
                              Text(DateFormat('HH:mm').format(c.lastSeen), style: const TextStyle(fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                          onTap: () {
                            state.selectCattle(c.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => CattleDetailsScreen(cattle: c)),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(BuildContext context, String label, AppState state) {
    final selected = state.statusFilter == label;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => state.setStatusFilter(label),
    );
  }
}
