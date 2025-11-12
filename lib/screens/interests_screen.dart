import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  // Liste des intérêts disponibles pour enfants
  final List<String> _availableInterests = [
    'Travail en équipe',
    'Défis individuels',
    'Activités en extérieur',
    'Activités en intérieur',
    'Rythme rapide et dynamique',
    'Jeux stratégiques',
    'Activités créatives',
    'Musique et rythme',
    'Contact avec les animaux',
    'Activités aquatiques',
    'Jeux en hauteur',
    'Développement de la force',
    'Amélioration de l\'endurance',
    'Exercices de flexibilité',
    'Jeux de précision',
    'Compétitions amicales',
    'Apprentissage de nouvelles compétences',
    'Amusement et divertissement',
  ];

  // Intérêts sélectionnés (multiples)
  Set<String> _selectedInterests = {};

  // Clé pour SharedPreferences
  static const String _interestsKey = 'selected_interests';

  @override
  void initState() {
    super.initState();
    _loadSelectedInterests();
  }

  // Charger les intérêts sélectionnés depuis SharedPreferences
  Future<void> _loadSelectedInterests() async {
    final prefs = await SharedPreferences.getInstance();
    final interestsString = prefs.getStringList(_interestsKey) ?? [];
    setState(() {
      _selectedInterests = interestsString.toSet();
    });
  }

  // Sauvegarder les intérêts dans SharedPreferences
  Future<void> _saveSelectedInterests() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_interestsKey, _selectedInterests.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Intérêts de l\'enfant'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre et description
            const Text(
              'Sélectionnez les préférences de votre enfant :',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choisissez plusieurs options pour des recommandations sportives adaptées.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 20),

            // Liste des checkboxes
            Expanded(
              child: ListView.builder(
                itemCount: _availableInterests.length,
                itemBuilder: (context, index) {
                  final interest = _availableInterests[index];
                  final isSelected = _selectedInterests.contains(interest);
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8.0),
                    child: CheckboxListTile(
                      title: Text(
                        interest,
                        style: const TextStyle(fontSize: 16),
                      ),
                      subtitle: isSelected
                          ? const Text(
                              'Sélectionné',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          : null,
                      value: isSelected,
                      onChanged: (bool? value) {
                        setState(() {
                          if (value == true) {
                            _selectedInterests.add(interest);
                          } else {
                            _selectedInterests.remove(interest);
                          }
                        });
                      },
                      activeColor: Theme.of(context).primaryColor,
                      checkColor: Colors.white,
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  );
                },
              ),
            ),

            // Bouton Valider
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _selectedInterests.isEmpty
                    ? null  // Désactiver si rien sélectionné
                    : () async {
                        await _saveSelectedInterests();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${_selectedInterests.length} intérêt(s) sauvegardé(s) !',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                icon: const Icon(Icons.save, color: Colors.white),
                label: Text(
                  'Valider (${_selectedInterests.length} sélectionné(s))',
                  style: const TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Theme.of(context).primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Résumé des sélectionnés (optionnel)
            if (_selectedInterests.isNotEmpty) ...[
              const Text(
                'Sélection actuelle :',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: _selectedInterests.map((interest) => Chip(
                  label: Text(interest),
                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                  labelStyle: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                )).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

