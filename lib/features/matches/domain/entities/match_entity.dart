class MatchEntity {
  final String id;
  final String homeTeam;
  final String awayTeam;
  final DateTime date;
  final String venue;
  final int? homeScore;
  final int? awayScore;
  final String? sinopsis;
  final String phase;
  final String? group;

  const MatchEntity({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.date,
    required this.venue,
    required this.phase,
    this.group,
    this.homeScore,
    this.awayScore,
    this.sinopsis,
  });
}
