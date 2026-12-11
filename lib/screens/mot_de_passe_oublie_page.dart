import 'package:firebase_auth/firebase_auth.dart';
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

  bool _envoiEnCours = false;
  String? _erreur;

  Future<void> _envoyerLien() async {
    if (_envoiEnCours || !_formKey.currentState!.validate()) return;

    final courriel = _courrielController.text.trim();
    setState(() {
      _envoiEnCours = true;
      _erreur = null;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: courriel);
    } on FirebaseAuthException catch (erreur) {
      // Affiche le même résultat pour les adresses inconnues.
      if (erreur.code != 'user-not-found') {
        if (!mounted) return;

        setState(() {
          _envoiEnCours = false;
          _erreur = switch (erreur.code) {
            'invalid-email' => 'Entre un courriel valide.',
            'network-request-failed' => 'Vérifie ta connexion Internet.',
            'too-many-requests' => 'Trop de demandes. Réessaie plus tard.',
            _ => 'Impossible de demander le lien. Réessaie.',
          };
        });
        return;
      }
    }

    if (!mounted) return;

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
    final theme = Theme.of(context);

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
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Entre ton courriel pour demander un lien '
                    'de réinitialisation.',
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _courrielController,
                    enabled: !_envoiEnCours,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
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
                  if (_erreur != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _erreur!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _envoiEnCours ? null : _envoyerLien,
                    child: Text(
                      _envoiEnCours ? 'Envoi en cours…' : 'Envoyer le lien',
                    ),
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