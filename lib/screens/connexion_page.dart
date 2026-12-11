import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/historique_seances.dart';
import 'accueil_page.dart';
import 'inscription_page.dart';
import 'interrupteur_theme.dart';
import 'mot_de_passe_oublie_page.dart';

class ConnexionPage extends StatefulWidget {
  const ConnexionPage({super.key});

  @override
  State<ConnexionPage> createState() => _ConnexionPageState();
}

class _ConnexionPageState extends State<ConnexionPage> {
  final _formKey = GlobalKey<FormState>();
  final _courrielController = TextEditingController();
  final _motDePasseController = TextEditingController();

  bool _enCours = false;
  bool _afficherRenvoi = false;
  String? _message;

  Future<void> _ouvrirInscription() async {
    final courriel = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(builder: (_) => const InscriptionPage()),
    );

    if (!mounted || courriel == null) return;

    setState(() {
      _courrielController.text = courriel;
      _motDePasseController.clear();
      _message = 'Ouvre le lien reçu par courriel, puis connecte-toi.';
      _afficherRenvoi = false;
    });
  }

  void _ouvrirMotDePasseOublie() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const MotDePasseOubliePage(),
      ),
    );
  }

  Future<void> _seConnecter({bool renvoyerLien = false}) async {
    if (_enCours || !_formKey.currentState!.validate()) return;

    final auth = FirebaseAuth.instance;
    final courriel = _courrielController.text.trim().toLowerCase();
    final motDePasse = _motDePasseController.text;

    setState(() {
      _enCours = true;
      _message = null;
      _afficherRenvoi = false;
    });

    try {
      final resultat = await auth.signInWithEmailAndPassword(
        email: courriel,
        password: motDePasse,
      );
      final utilisateur = resultat.user!;

      if (!utilisateur.emailVerified) {
        try {
          if (renvoyerLien) await utilisateur.sendEmailVerification();

          if (!mounted) return;

          setState(() {
            _afficherRenvoi = true;
            _message = renvoyerLien
                ? 'Nouveau lien envoyé. Vérifie aussi les courriels indésirables.'
                : 'Vérifie ton adresse courriel avant de te connecter.';
          });
        } finally {
          await auth.signOut();
        }
        return;
      }

      if (!mounted) return;

      try {
        await historiqueSeances.charger(utilisateur.uid);
      } on FirebaseException {
        await auth.signOut();
        if (!mounted) return;

        setState(() {
          _message = 'Impossible de charger les séances. Réessaie dans un instant.';
        });
        return;
      }

      if (!mounted) return;
      final nom = utilisateur.displayName?.trim();
      _motDePasseController.clear();

      Navigator.pushReplacement<void, void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => AccueilPage(
            nom: nom == null || nom.isEmpty ? courriel.split('@').first : nom,
            courriel: utilisateur.email ?? courriel,
          ),
        ),
      );
    } on FirebaseAuthException catch (erreur) {
      if (!mounted) return;

      setState(() {
        _afficherRenvoi = renvoyerLien;
        _message = switch (erreur.code) {
          'invalid-credential' ||
          'user-not-found' ||
          'wrong-password' => 'Courriel ou mot de passe incorrect.',
          'user-disabled' => 'Ce compte est désactivé.',
          'too-many-requests' => 'Trop de tentatives. Réessaie plus tard.',
          'network-request-failed' => 'Vérifie ta connexion Internet.',
          _ => renvoyerLien
              ? 'Impossible de renvoyer le lien. Réessaie.'
              : 'Impossible de se connecter. Réessaie.',
        };
      });
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  void dispose() {
    _courrielController.dispose();
    _motDePasseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final couleurs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.fitness_center),
            SizedBox(width: 12),
            Text('Fitness'),
          ],
        ),
        backgroundColor: couleurs.surface,
        foregroundColor: couleurs.onSurface,
      ),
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
                  const InterrupteurTheme(),
                  const SizedBox(height: 16),
                  Text('BIENVENUE', style: theme.textTheme.labelMedium),
                  const SizedBox(height: 16),
                  Text(
                    'Heureux de te revoir.',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('Connecte-toi pour retrouver tes entraînements.'),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _courrielController,
                    enabled: !_enCours,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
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
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _motDePasseController,
                    enabled: !_enCours,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      labelText: 'Mot de passe',
                      border: OutlineInputBorder(),
                    ),
                    validator: (valeur) {
                      if (valeur == null || valeur.isEmpty) {
                        return 'Entre ton mot de passe.';
                      }
                      return null;
                    },
                    onFieldSubmitted: (_) => _seConnecter(),
                  ),
                  if (_message != null) ...[
                    const SizedBox(height: 12),
                    Text(_message!),
                  ],
                  if (_afficherRenvoi)
                    TextButton(
                      onPressed: _enCours
                          ? null
                          : () => _seConnecter(renvoyerLien: true),
                      child: const Text('Renvoyer le lien de vérification'),
                    ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _enCours ? null : () => _seConnecter(),
                    child: Text(_enCours ? 'Connexion…' : 'Se connecter'),
                  ),
                  TextButton(
                    onPressed: _enCours ? null : _ouvrirMotDePasseOublie,
                    child: const Text('Mot de passe oublié ?'),
                  ),
                  TextButton(
                    onPressed: _enCours ? null : _ouvrirInscription,
                    child: const Text('Créer un compte'),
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