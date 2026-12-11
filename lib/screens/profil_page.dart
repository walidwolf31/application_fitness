import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'informations_personnelles_page.dart';
import 'statistiques_page.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({
    super.key,
    required this.nom,
    required this.courriel,
  });

  final String nom;
  final String courriel;

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  bool _deconnexionEnCours = false;

  Future<void> _seDeconnecter() async {
    if (_deconnexionEnCours) return;

    setState(() => _deconnexionEnCours = true);

    try {
      await FirebaseAuth.instance.signOut();
    } on FirebaseAuthException {
      if (!mounted) return;

      setState(() => _deconnexionEnCours = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La déconnexion a échoué. Réessaie.'),
        ),
      );
      return;
    }

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil<void>(
      context,
      '/connexion',
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Icon(Icons.person_outline, size: 48),
              ),
              const SizedBox(height: 16),
              Text(widget.nom, style: theme.textTheme.headlineMedium),
              Text(widget.courriel),
              const SizedBox(height: 24),
              ListTile(
                title: const Text('Informations personnelles'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _deconnexionEnCours
                    ? null
                    : () => Navigator.push<void>(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => InformationsPersonnellesPage(
                              nom: widget.nom,
                              courriel: widget.courriel,
                            ),
                          ),
                        ),
              ),
              ListTile(
                title: const Text('Mes statistiques'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _deconnexionEnCours
                    ? null
                    : () => Navigator.push<void>(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => const StatistiquesPage(),
                          ),
                        ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: Text(
                  _deconnexionEnCours ? 'Déconnexion…' : 'Se déconnecter',
                ),
                onPressed: _deconnexionEnCours ? null : _seDeconnecter,
              ),
            ],
          ),
        ),
      ),
    );
  }
}