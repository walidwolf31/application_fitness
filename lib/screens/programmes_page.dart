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

  Future<void> _modifierProgramme(int index) async {
    final nom = await showDialog<String>(
      context: context,
      builder: (_) => _FormulaireProgramme(
        nomInitial: _programmes[index],
      ),
    );

    if (nom == null || !mounted) return;

    setState(() {
      _programmes[index] = nom;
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
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                tooltip: 'Modifier le programme',
                onPressed: () => _modifierProgramme(index),
              ),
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
  const _FormulaireProgramme({this.nomInitial});

  final String? nomInitial;

  @override
  State<_FormulaireProgramme> createState() => _FormulaireProgrammeState();
}

class _FormulaireProgrammeState extends State<_FormulaireProgramme> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.nomInitial);
  }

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
    final modification = widget.nomInitial != null;

    return AlertDialog(
      title: Text(
        modification ? 'Modifier le programme' : 'Nouveau programme',
      ),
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
          child: Text(modification ? 'Enregistrer' : 'Ajouter'),
        ),
      ],
    );
  }
}