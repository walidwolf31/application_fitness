import 'package:flutter/material.dart';

import 'courriel_envoye_page.dart';

class MotDePasseOubliePage extends StatefulWidget {
  const MotDePasseOubliePage({super.key});

  @override
  State<MotDePasseOubliePage> createState() => _MotDePasseOubliePageState();
}

class _MotDePasseOubliePageState extends State<MotDePasseOubliePage> {
  final _formKey = GlobalKey<FormState>();
  final _courrielController = TextEditingController();

  void _envoyerLien() {
    if (!_formKey.currentState!.validate()) return;

    final courriel = _courrielController.text.trim();

    Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => CourrielEnvoyePage(courriel: courriel),
      ),
    );
  }

  @override
  void dispose() {
    _courrielController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mot de passe oublié')),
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
                  Text(
                    'On t’aide à revenir.',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  const Text('Entre ton courriel pour demander un lien de réinitialisation.'),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _courrielController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Courriel',
                      border: OutlineInputBorder(),
                    ),
                    validator: (valeur) {
                      final courriel = valeur?.trim() ?? '';
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                          .hasMatch(courriel)) {
                        return 'Entre un courriel valide.';
                      }
                      return null;
                    },
                    onFieldSubmitted: (_) => _envoyerLien(),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _envoyerLien,
                    child: const Text('Envoyer le lien'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Retour à la connexion'),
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