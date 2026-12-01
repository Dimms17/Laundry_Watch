// Author: Danish (2313409)
// Screen 2 — Machine Detail. Edit -> opens Screen 3 prefilled.

import 'package:flutter/material.dart';
import '../models/laundry_machine.dart';
import 'machine_form_screen.dart';

class DetailScreen extends StatelessWidget {
  final LaundryMachine machine;

  const DetailScreen({super.key, required this.machine});

  @override
  Widget build(BuildContext context) {
    final statusText = machine.isFree
        ? 'FREE'
        : 'BUSY (${machine.minutesLeft} mins left)';

    return Scaffold(
      appBar: AppBar(
        title: Text(machine.name),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MachineFormScreen(machine: machine),
                ),
              );
            },
            child: const Text('Edit'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      machine.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text('Mahallah: ${machine.mahallah}'),
                    Text(
                      'Type: ${machine.type} | RM ${machine.price.toStringAsFixed(2)}',
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Status: $statusText',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: machine.isFree ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Status toggle coming in Milestone 2'),
                  ),
                );
              },
              icon: const Icon(Icons.swap_horiz),
              label: Text(machine.isFree ? 'Mark as BUSY' : 'Mark as FREE'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Delete confirm dialog coming in Milestone 2'),
                  ),
                );
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete Machine'),
            ),
          ],
        ),
      ),
    );
  }
}
