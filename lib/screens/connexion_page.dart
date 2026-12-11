import 'package:flutter/material.dart';

import 'interrupteur_theme.dart';
import 'accueil_page.dart';
import 'inscription_page.dart';
import 'mot_de_passe_oublie_page.dart';

class ConnexionPage extends StatefulWidget {
  const ConnexionPage({super.key});

  @override
  State<ConnexionPage> createState() => _ConnexionPageState();
}

class _ConnexionPageState extends State<ConnexionPage> {
  static final Map<String, ({String nom, String motDePasse})> _comptes = {
    'walid@yahoo.com': (nom: 'Walid Dahmane', motDePasse: '12345678'),
  };

  final _formKey = GlobalKey<FormState>();
  final _courrielController = TextEditingController();
  final _motDePasseController = TextEditingController();

  String? _erreurConnexion;

  Future<void> _ouvrirInscription() async {
    final compte = await Navigator.push<
        ({String nom, String courriel, String motDePasse})>(
      context,
      MaterialPageRoute<({String nom, String courriel, String motDePasse})>(
        builder: (_) => InscriptionPage(
          courrielExiste: _comptes.containsKey,
        ),
      ),
    );

    if (!mounted || compte == null) return;

    setState(() {
      _comptes[compte.courriel] = (
        nom: compte.nom,
        motDePasse: compte.motDePasse,
      );
      _courrielController.text = compte.courriel;
      _motDePasseController.clear();
      _erreurConnexion = null;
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

  void _seConnecter() {
    setState(() => _erreurConnexion = null);

    if (!_formKey.currentState!.validate()) return;

    final courriel = _courrielController.text.trim().toLowerCase();
    final motDePasse = _motDePasseController.text;
    final compte = _comptes[courriel];

    if (compte == null || compte.motDePasse != motDePasse) {
      setState(() {
        _erreurConnexion = 'Courriel ou mot de passe incorrect.';
      });
      return;
    }

    Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => AccueilPage(
          nom: compte.nom,
          courriel: courriel,
        ),
      ),
    );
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
                  const Text(
                    'Connecte-toi pour retrouver tes entraînements.',
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _courrielController,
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
                  if (_erreurConnexion != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _erreurConnexion!,
                      style: TextStyle(color: couleurs.error),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _seConnecter,
                    child: const Text('Se connecter'),
                  ),
                  TextButton(
                    onPressed: _ouvrirMotDePasseOublie,
                    child: const Text('Mot de passe oublié ?'),
                  ),
                  TextButton(
                    onPressed: _ouvrirInscription,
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