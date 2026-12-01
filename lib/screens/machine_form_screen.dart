// Author: Faiz (2315641)
// Screen 3 — Add / Edit Machine form.
// machine == null -> "Add Machine"; machine passed from Detail -> "Edit Machine" (prefilled).

import 'package:flutter/material.dart';
import '../models/laundry_machine.dart';

class MachineFormScreen extends StatefulWidget {
  final LaundryMachine? machine;

  const MachineFormScreen({super.key, this.machine});

  @override
  State<MachineFormScreen> createState() => _MachineFormScreenState();
}

class _MachineFormScreenState extends State<MachineFormScreen> {
  late TextEditingController _nameController;
  late TextEditingController _mahallahController;
  late TextEditingController _priceController;
  late TextEditingController _minsController;
  late String _type;
  late bool _isFree;

  bool get _isEditing => widget.machine != null;

  @override
  void initState() {
    super.initState();
    final m = widget.machine;
    _nameController = TextEditingController(text: m?.name ?? '');
    _mahallahController = TextEditingController(text: m?.mahallah ?? '');
    _priceController = TextEditingController(
      text: m != null ? m.price.toStringAsFixed(2) : '',
    );
    _minsController = TextEditingController(
      text: m != null ? m.minutesLeft.toString() : '0',
    );
    _type = m?.type ?? 'Washer';
    _isFree = m?.isFree ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mahallahController.dispose();
    _priceController.dispose();
    _minsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Machine' : 'Add Machine'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Machine Name *',
              hintText: 'e.g. Washer A1',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _mahallahController,
            decoration: const InputDecoration(
              labelText: 'Mahallah & Block *',
              hintText: 'e.g. Mahallah Ali - Block B',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Type: '),
              ChoiceChip(
                label: const Text('Washer'),
                selected: _type == 'Washer',
                onSelected: (_) => setState(() => _type = 'Washer'),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Dryer'),
                selected: _type == 'Dryer',
                onSelected: (_) => setState(() => _type = 'Dryer'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Price (RM) *',
              hintText: 'e.g. 3.00',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Free now'),
            value: _isFree,
            onChanged: (val) => setState(() => _isFree = val ?? true),
          ),
          if (!_isFree)
            TextField(
              controller: _minsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Minutes Left',
                border: OutlineInputBorder(),
              ),
            ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              // Validation & saving wired up in Milestone 2
              Navigator.pop(context);
            },
            child: const Text('Save Machine'),
          ),
        ],
      ),
    );
  }
}
