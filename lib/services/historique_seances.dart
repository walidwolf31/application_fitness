class HistoriqueSeances {
  final List<({DateTime date, Duration duree, String? nom})> _seances = [];

  void ajouter(Duration duree, {required String nom}) {
    _seances.add((
    date: DateTime.now(),
    duree: duree,
    nom: nom,
  ));
}
Iterable<({DateTime date, Duration duree, String? nom})>
    get seancesRecentes => _seances.reversed;
  int get nombreSeances => _seances.length;

  Duration get dureeTotale {
    return _seances.fold(
      Duration.zero,
      (total, seance) => total + seance.duree,
    );
  }

  List<int> nombreParJourCetteSemaine() {
    final maintenant = DateTime.now();
    final lundi = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day - (maintenant.weekday - DateTime.monday),
    );
    final lundiSuivant = DateTime(lundi.year, lundi.month, lundi.day + 7);
    final compteurs = List<int>.filled(7, 0);

    for (final seance in _seances) {
      if (!seance.date.isBefore(lundi) && seance.date.isBefore(lundiSuivant)) {
        compteurs[seance.date.weekday - DateTime.monday]++;
      }
    }

    return compteurs;
  }
}

final historiqueSeances = HistoriqueSeances();