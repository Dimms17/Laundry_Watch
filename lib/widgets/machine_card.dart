// Author: Faiz (2315641)
// Reusable card used on Home (Screen 1) and About (Screen 4).

import 'package:flutter/material.dart';
import '../models/laundry_machine.dart';

class MachineCard extends StatelessWidget {
  final LaundryMachine machine;
  final VoidCallback? onTap;

  const MachineCard({
    super.key,
    required this.machine,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusText =
        machine.isFree ? 'FREE' : 'BUSY ${machine.minutesLeft}m';
    final statusColor = machine.isFree ? Colors.green : Colors.red;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          machine.type == 'Washer'
              ? Icons.local_laundry_service
              : Icons.dry_cleaning,
          size: 32,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(
          machine.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${machine.mahallah} • RM ${machine.price.toStringAsFixed(2)}',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                // If your Flutter is older than 3.27 and this line errors,
                // change it to: statusColor.withOpacity(0.15)
                color: statusColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: statusColor),
              ),
              child: Text(
                statusText,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Icon(
              machine.isFavourite ? Icons.star : Icons.star_border,
              size: 18,
              color: machine.isFavourite ? Colors.amber : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
