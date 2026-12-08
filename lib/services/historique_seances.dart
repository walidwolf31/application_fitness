class HistoriqueSeances {
  final List<Duration> _durees = [];

  void ajouter(Duration duree) {
    _durees.add(duree);
  }

  int get nombreSeances => _durees.length;

  Duration get dureeTotale {
    return _durees.fold(
      Duration.zero,
      (total, duree) => total + duree,
    );
  }
}

final historiqueSeances = HistoriqueSeances();