import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

typedef SerieEffectuee = ({int repetitions, double? chargeKg});

typedef SeanceEnregistree = ({
  DateTime date,
  Duration duree,
  String? nom,
  List<SerieEffectuee> series,
});

class HistoriqueSeances {
  final List<SeanceEnregistree> _seances = [];
  String? _uidCharge;

  CollectionReference<Map<String, dynamic>> _collection(String uid) {
    return FirebaseFirestore.instance
        .collection('utilisateurs')
        .doc(uid)
        .collection('seances');
  }

  Future<void> charger(String uid) async {
    _uidCharge = null;
    _seances.clear();

    final resultat = await _collection(uid).orderBy('date').get();
    if (FirebaseAuth.instance.currentUser?.uid != uid) return;

    for (final document in resultat.docs) {
      final donnees = document.data();
      final date = donnees['date'];
      final dureeMs = donnees['dureeMs'];
      final nom = donnees['nom'];
      final seriesBrutes = donnees['series'];

      if (date is! Timestamp || dureeMs is! int) continue;

      final series = <SerieEffectuee>[];
      if (seriesBrutes is List) {
        for (final entree in seriesBrutes) {
          if (entree is! Map) continue;

          final repetitions = entree['repetitions'];
          final charge = entree['chargeKg'];
          if (repetitions is int) {
            series.add((
              repetitions: repetitions,
              chargeKg: charge is num ? charge.toDouble() : null,
            ));
          }
        }
      }

      _seances.add((
        date: date.toDate().toLocal(),
        duree: Duration(milliseconds: dureeMs),
        nom: nom is String ? nom : null,
        series: List.unmodifiable(series),
      ));
    }

    _uidCharge = uid;
  }

  Future<void> ajouter(
    Duration duree, {
    required String nom,
    List<SerieEffectuee> series = const [],
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid != _uidCharge) {
      throw StateError('Reconnecte-toi avant d’enregistrer une séance.');
    }

    final date = DateTime.now();
    final seriesEnregistrees = List<SerieEffectuee>.unmodifiable(series);

    await _collection(uid).add({
      'date': Timestamp.fromDate(date),
      'dureeMs': duree.inMilliseconds,
      'nom': nom,
      'series': [
        for (final serie in seriesEnregistrees)
          {
            'repetitions': serie.repetitions,
            'chargeKg': serie.chargeKg,
          },
      ],
    });

    if (FirebaseAuth.instance.currentUser?.uid == uid && _uidCharge == uid) {
      _seances.add((
        date: date,
        duree: duree,
        nom: nom,
        series: seriesEnregistrees,
      ));
    }
  }

  Iterable<SeanceEnregistree> get seancesRecentes {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid != _uidCharge) return const <SeanceEnregistree>[];
    return _seances.reversed;
  }

  int get nombreSeances => seancesRecentes.length;

  Duration get dureeTotale => seancesRecentes.fold(
    Duration.zero,
    (total, seance) => total + seance.duree,
  );

  List<int> nombreParJourCetteSemaine() {
    final maintenant = DateTime.now();
    final lundi = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day - (maintenant.weekday - DateTime.monday),
    );
    final lundiSuivant = DateTime(lundi.year, lundi.month, lundi.day + 7);
    final compteurs = List<int>.filled(7, 0);

    for (final seance in seancesRecentes) {
      if (!seance.date.isBefore(lundi) && seance.date.isBefore(lundiSuivant)) {
        compteurs[seance.date.weekday - DateTime.monday]++;
      }
    }

    return compteurs;
  }
}

final historiqueSeances = HistoriqueSeances();