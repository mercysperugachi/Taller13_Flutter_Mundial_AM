import 'package:flutter/material.dart';
import '../domain/entities/match_entity.dart';
import '../data/match_repository.dart';

class MatchDetailScreen extends StatelessWidget {
  final String matchId;

  const MatchDetailScreen({Key? key, required this.matchId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const primaryWine = Color(0xFF5B0E0E);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryWine,
        title: const Text('Detalle del partido'),
      ),
      body: FutureBuilder<MatchEntity?>(
        future: MatchRepository.getById(matchId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final m = snapshot.data;
          if (m == null) {
            return const Center(child: Text('Partido no encontrado'));
          }

          final localDate = m.date.toLocal().toString().split('.').first;
          final score = (m.homeScore != null && m.awayScore != null)
              ? '${m.homeScore} - ${m.awayScore}'
              : 'vs';

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${m.homeTeam}  $score  ${m.awayTeam}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Fecha y hora: $localDate'),
                const SizedBox(height: 8),
                Text('Estadio: ${m.venue}'),
                const SizedBox(height: 8),
                Text('Fase: ${m.phase}'),
                const SizedBox(height: 8),
                if (!(m.phase.toLowerCase().contains('elimin') && (m.group == null)))
                  if (m.group != null) Text('Grupo: ${m.group}'),
                const SizedBox(height: 12),
                if (m.sinopsis != null) ...[
                  const Text('Sinopsis:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(m.sinopsis!),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
