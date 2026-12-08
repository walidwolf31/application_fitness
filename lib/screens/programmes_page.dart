import 'package:flutter/material.dart';

class ProgrammesPage extends StatefulWidget {
  const ProgrammesPage({super.key});

  @override
  State<ProgrammesPage> createState() => _ProgrammesPageState();
}

class _ProgrammesPageState extends State<ProgrammesPage> {
  final List<String> _programmes = [
    'Haut du corps',
    'Bas du corps',
    'Cardio',
  ];

  Future<void> _ajouterProgramme() async {
    final nom = await showDialog<String>(
      context: context,
      builder: (_) => const _FormulaireProgramme(),
    );

    if (nom == null || !mounted) return;

    setState(() {
      _programmes.add(nom);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Programmes')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _programmes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text(_programmes[index]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterProgramme,
        tooltip: 'Ajouter un programme',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _FormulaireProgramme extends StatefulWidget {
  const _FormulaireProgramme();

  @override
  State<_FormulaireProgramme> createState() => _FormulaireProgrammeState();
}

class _FormulaireProgrammeState extends State<_FormulaireProgramme> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  void _enregistrer() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, _nomController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nouveau programme'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _nomController,
          decoration: const InputDecoration(labelText: 'Nom du programme'),
          validator: (valeur) {
            if (valeur == null || valeur.trim().isEmpty) {
              return 'Entre un nom de programme.';
            }
            return null;
          },
          onFieldSubmitted: (_) => _enregistrer(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: _enregistrer,
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}