import 'package:flutter/material.dart';

class ActivitySelection extends StatelessWidget {
  final double selectedValue;
  final ValueChanged<double> onChanged;

  const ActivitySelection({super.key, required this.selectedValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Niveau d\'activité physique', 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          children: [
            {'val': 0.0, 'label': 'Peu actif'},
            {'val': 1.0, 'label': 'Modéré'},
            {'val': 2.0, 'label': 'Très actif'}
          ].map((item) {
            return ChoiceChip(
              label: Text(item['label'] as String),
              selected: selectedValue == (item['val'] as double),
              onSelected: (selected) {
                if (selected) onChanged(item['val'] as double);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
