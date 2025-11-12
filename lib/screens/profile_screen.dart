import 'package:flutter/material.dart';
import '../widgets/profile_widgets/profile_header.dart' as ph;
import '../widgets/profile_widgets/age_slider.dart';
import '../widgets/profile_widgets/gender_selection.dart';
import '../widgets/profile_widgets/measurement_field.dart';
import '../widgets/profile_widgets/activity_selection.dart';
import '../widgets/common/app_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  int _age = 8;
  String _gender = 'Boy';
  double _activityLevel = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( 
        title: const Text('Profil enfant'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Widgets séparés
            const ph.ProfileHeader(),
            const SizedBox(height: 24),
            
            // Name input (replaced missing NameField widget)
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nom',
                hintText: 'ex: Jules',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            
            AgeSlider(
              value: _age.toDouble(),
              onChanged: (value) => setState(() => _age = value.round()),
            ),
            const SizedBox(height: 20),
            
            GenderSelection(
              selectedValue: _gender,
              onChanged: (value) => setState(() => _gender = value),
            ),
            const SizedBox(height: 20),
            
            MeasurementField(
              controller: _heightController,
              label: 'Taille',
              hint: 'ex: 130',
              icon: Icons.straighten,
              suffixText: 'cm',
            ),
            const SizedBox(height: 20),
            
            MeasurementField(
              controller: _weightController,
              label: 'Poids',
              hint: 'ex: 28',
              icon: Icons.monitor_weight,
              suffixText: 'kg',
            ),
            const SizedBox(height: 20),
            
            ActivitySelection(
              selectedValue: _activityLevel,
              onChanged: (value) => setState(() => _activityLevel = value),
            ),
            const SizedBox(height: 30),
            
            AppButton(
              text: 'Continuer',
              onPressed: _submitProfile,
            ),
          ],
        ),
      ),
    );
  }

  void _submitProfile() {
    String name = _nameController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Profil enregistré pour ${name.isEmpty ? "l'enfant" : name}'),
      backgroundColor: Colors.green,
    ));
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }
}

