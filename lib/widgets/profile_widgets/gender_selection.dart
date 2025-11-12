import 'package:flutter/material.dart';

class GenderSelection extends StatelessWidget {
  final String selectedValue;
  final ValueChanged<String> onChanged;

  const GenderSelection({super.key, required this.selectedValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Sexe', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          children: ['Boy', 'Girl', 'Prefer not to say'].map((value) {
            return ChoiceChip(
              label: Text(value == 'Boy' ? 'Garçon' : value == 'Girl' ? 'Fille' : 'Non renseigné'),
              selected: selectedValue == value,
              onSelected: (selected) {
                if (selected) onChanged(value);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
