// Author: Adam (2313233)
// Screen 4 — About / My Mahallah. Reuses MachineCard for pinned machines.

import 'package:flutter/material.dart';
import '../models/laundry_machine.dart';
import '../widgets/machine_card.dart';

class AboutScreen extends StatelessWidget {
  final List<LaundryMachine> pinnedMachines;

  const AboutScreen({super.key, required this.pinnedMachines});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Laundry Watch')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Laundry Watch v1.0',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          const Text(
            'Find a free washer or dryer in your IIUM mahallah, fast.',
          ),
          const Divider(height: 32),
          Text(
            'Team Members & Roles',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          const Text('• Dinie (2312409) — Model, Storage & Home List'),
          const Text('• Faiz (2315641) — Add/Edit Form, Delete, MachineCard & E1'),
          const Text('• Danish (2313409) — Detail Screen & E8'),
          const Text('• Adam (2313233) — About Screen, E2 & README'),
          const Divider(height: 32),
          Text(
            'Pinned Machines (${pinnedMachines.length})',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ...pinnedMachines.map((m) => MachineCard(machine: m)),
        ],
      ),
    );
  }
}
