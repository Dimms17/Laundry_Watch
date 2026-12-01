// Author: Dinie (2312409)
// Screen 1 — Home Laundry List.
// Navigation: tap card -> Detail, tap (i) -> About, tap (+) -> Add Machine form.

import 'package:flutter/material.dart';
import '../data/dummy_machines.dart';
import '../models/laundry_machine.dart';
import '../widgets/machine_card.dart';
import 'about_screen.dart';
import 'detail_screen.dart';
import 'machine_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<LaundryMachine> _machines = List.from(dummyMachines);
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final freeCount = _machines.where((m) => m.isFree).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laundry Watch'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About Laundry Watch',
            onPressed: () {
              final pinned = _machines.where((m) => m.isFavourite).toList();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AboutScreen(pinnedMachines: pinned),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Free machine count banner
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$freeCount of ${_machines.length} Machines Free',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),

          // Search bar (search logic wired up in Milestone 2)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search mahallah or machine...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),

          // Filter chips (actual filtering wired up in Milestone 2)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Wrap(
              spacing: 8,
              children: ['All', 'Free', 'Busy', 'Fav'].map((label) {
                return ChoiceChip(
                  label: Text(label),
                  selected: _selectedFilter == label,
                  onSelected: (_) => setState(() => _selectedFilter = label),
                );
              }).toList(),
            ),
          ),

          // Machine list using the reusable MachineCard
          Expanded(
            child: ListView.builder(
              itemCount: _machines.length,
              itemBuilder: (context, index) {
                final machine = _machines[index];
                return MachineCard(
                  machine: machine,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(machine: machine),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MachineFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
