import '../domain/entities/match_entity.dart';

class MatchRepository {
  static final List<MatchEntity> _sample = [
    MatchEntity(
      id: 'm1',
      homeTeam: 'Argentina',
      awayTeam: 'France',
      date: DateTime.utc(2026, 6, 12, 18, 0),
      venue: 'Estadio A',
      phase: 'Fase de grupos',
      group: 'A',
      homeScore: null,
      awayScore: null,
      sinopsis: 'Partido inaugural emocionante',
    ),
    MatchEntity(
      id: 'm2',
      homeTeam: 'Brasil',
      awayTeam: 'Uruguay',
      date: DateTime.utc(2026, 7, 5, 21, 0),
      venue: 'Estadio B',
      phase: 'Eliminatoria',
      group: null,
      homeScore: 2,
      awayScore: 1,
      sinopsis: null,
    ),
  ];

  static Future<List<MatchEntity>> getMatchesByDate(DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _sample.where((m) {
      final d = m.date.toLocal();
      return d.year == date.year && d.month == date.month && d.day == date.day;
    }).toList();
  }

  static Future<MatchEntity?> getById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _sample.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }
}
