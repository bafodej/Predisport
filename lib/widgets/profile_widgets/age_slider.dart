import 'package:flutter/material.dart';

class AgeSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const AgeSlider({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Âge (${value.round()} ans)', 
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Slider(
          value: value,
          min: 2,
          max: 18,
          divisions: 16,
          activeColor: Colors.blue,
          inactiveColor: Colors.blue.shade100,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
