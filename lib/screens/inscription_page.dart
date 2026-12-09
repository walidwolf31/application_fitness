import 'package:flutter/material.dart';

class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key, required this.courrielExiste});

  final bool Function(String) courrielExiste;

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _courrielController = TextEditingController();
  final _motDePasseController = TextEditingController();

  String get _courriel => _courrielController.text.trim().toLowerCase();

  void _inscrire() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      (
        nom: _nomController.text.trim(),
        courriel: _courriel,
        motDePasse: _motDePasseController.text,
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _courrielController.dispose();
    _motDePasseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Créer un compte')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('À toi de jouer.', style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _nomController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Nom complet',
                      border: OutlineInputBorder(),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.trim().isEmpty) {
                        return 'Entre ton nom complet.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _courrielController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Courriel',
                      border: OutlineInputBorder(),
                    ),
                    validator: (_) {
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(_courriel)) {
                        return 'Entre un courriel valide.';
                      }
                      if (widget.courrielExiste(_courriel)) {
                        return 'Ce courriel est déjà utilisé.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _motDePasseController,
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Mot de passe',
                      border: OutlineInputBorder(),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.trim().length < 8) {
                        return 'Utilise au moins 8 caractères.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      labelText: 'Confirmer le mot de passe',
                      border: OutlineInputBorder(),
                    ),
                    validator: (valeur) {
                      if (valeur != _motDePasseController.text) {
                        return 'Les mots de passe doivent être identiques.';
                      }
                      return null;
                    },
                    onFieldSubmitted: (_) => _inscrire(),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _inscrire,
                    child: const Text('S’inscrire'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Déjà un compte ? Se connecter'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}