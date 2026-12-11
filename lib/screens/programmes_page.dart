import 'package:flutter/material.dart';
import 'creer_programme_page.dart';
import 'detail_programme_page.dart';
import 'bouton_accueil.dart';


class ProgrammesPage extends StatefulWidget {
  const ProgrammesPage({super.key});

  @override
  State<ProgrammesPage> createState() => _ProgrammesPageState();
}

class _ProgrammesPageState extends State<ProgrammesPage> {
  static final List<String> _programmes = [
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

  Future<void> _supprimerProgramme(int index) async {
    final nom = _programmes[index];

    final confirmation = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer le programme ?'),
        content: Text('Veux-tu supprimer « $nom » ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmation != true || !mounted) return;

    setState(() {
      _programmes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Programmes'),
  actions: const [BoutonAccueil()],
),
      
      body: ListView(
  padding: const EdgeInsets.all(16),
  children: [
    FilledButton.icon(
  icon: const Icon(Icons.add),
  label: const Text('Créer mon programme'),
  onPressed: () => Navigator.push<void>(
    context,
    MaterialPageRoute<void>(
      builder: (_) => const CreerProgrammePage(),
    ),
  ),
),
const SizedBox(height: 12),
    if (!_programmes.any(
      (nom) => nom.trim().toLowerCase() == 'prise de masse',
    ))
      Card(
        child: ListTile(
          leading: const Icon(Icons.fitness_center),
          title: const Text('Prise de masse'),
          subtitle: const Text('Programme prédéfini · 3 séances'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push<void>(
            context,
            MaterialPageRoute<void>(
              builder: (_) => const DetailProgrammePage(
                nom: 'Prise de masse',
              ),
            ),
          ),
        ),
      ),
      if (!_programmes.any(
  (nom) => nom.trim().toLowerCase() == 'perte de gras',
))
  Card(
    child: ListTile(
      leading: const Icon(Icons.directions_run),
      title: const Text('Perte de gras'),
      subtitle: const Text('Programme prédéfini · 3 séances'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => const DetailProgrammePage(nom: 'Perte de gras'),
        ),
      ),
    ),
  ),
    for (final (index, nom) in _programmes.indexed)
      Card(
        child: ListTile(
          leading: const Icon(Icons.fitness_center),
          title: Text(nom),
          onTap: () => Navigator.push<void>(
            context,
            MaterialPageRoute<void>(
              builder: (_) => DetailProgrammePage(nom: nom),
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                tooltip: 'Modifier le programme',
                onPressed: () => _modifierProgramme(index),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Supprimer le programme',
                onPressed: () => _supprimerProgramme(index),
              ),
            ],
          ),
        ),
      ),
  ],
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