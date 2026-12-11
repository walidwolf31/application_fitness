import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key});

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _courrielController = TextEditingController();
  final _motDePasseController = TextEditingController();

  bool _enCours = false;
  String? _message;

  String get _courriel => _courrielController.text.trim().toLowerCase();

  Future<void> _inscrire() async {
    if (_enCours || !_formKey.currentState!.validate()) return;

    final auth = FirebaseAuth.instance;
    final nom = _nomController.text.trim();
    final courriel = _courriel;
    final motDePasse = _motDePasseController.text;

    setState(() {
      _enCours = true;
      _message = null;
    });

    var compteCree = false;

    try {
      final resultat = await auth.createUserWithEmailAndPassword(
        email: courriel,
        password: motDePasse,
      );
      compteCree = true;

      final utilisateur = resultat.user!;
      try {
        await utilisateur.updateDisplayName(nom);
        await utilisateur.sendEmailVerification();
      } finally {
        await auth.signOut();
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Compte créé. Vérifie ta boîte de courriels.'),
        ),
      );
      Navigator.pop(context, courriel);
    } on FirebaseAuthException catch (erreur) {
      if (!mounted) return;

      setState(() {
        _message = compteCree
            ? 'Compte créé. Retourne à la connexion pour renvoyer le lien.'
            : switch (erreur.code) {
                'email-already-in-use' => 'Ce courriel est déjà utilisé.',
                'invalid-email' => 'Entre un courriel valide.',
                'weak-password' => 'Choisis un mot de passe plus fort.',
                'network-request-failed' => 'Vérifie ta connexion Internet.',
                _ => 'Impossible de créer le compte. Réessaie.',
              };
      });
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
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
                    enabled: !_enCours,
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
                    enabled: !_enCours,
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
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _motDePasseController,
                    enabled: !_enCours,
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
                    enabled: !_enCours,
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
                  if (_message != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _message!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _enCours ? null : _inscrire,
                    child: Text(_enCours ? 'Création en cours…' : 'S’inscrire'),
                  ),
                  TextButton(
                    onPressed: _enCours ? null : () => Navigator.pop(context),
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