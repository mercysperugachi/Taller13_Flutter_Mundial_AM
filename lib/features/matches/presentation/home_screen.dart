import 'package:flutter/material.dart';
import '../domain/entities/match_entity.dart';
import '../data/match_repository.dart';
import 'match_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime _selectedDate = DateTime.now().toLocal();
  late Future<List<MatchEntity>> _futureMatches;

  @override
  void initState() {
    super.initState();
    _loadForSelectedDate();
  }

  void _loadForSelectedDate() {
    _futureMatches = MatchRepository.getMatchesByDate(_selectedDate);
  }

  Future<void> _pickDate() async {
    final first = DateTime(2026, 6, 11);
    final last = DateTime(2026, 7, 19);

    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(first) || _selectedDate.isAfter(last)
          ? first
          : _selectedDate,
      firstDate: first,
      lastDate: last,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: const Color(0xFF5B0E0E),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _loadForSelectedDate();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mundial 2026'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: _pickDate,
          )
        ],
      ),
      body: FutureBuilder<List<MatchEntity>>(
        future: _futureMatches,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final matches = snapshot.data ?? [];
          if (matches.isEmpty) {
            return const Center(child: Text('No hay partidos del Mundial en esta fecha'));
          }

          return ListView.builder(
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final m = matches[index];
              final score = (m.homeScore != null && m.awayScore != null)
                  ? '${m.homeScore} - ${m.awayScore}'
                  : 'vs';

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    title: Text('${m.homeTeam}  $score  ${m.awayTeam}'),
                    subtitle: Text(m.phase.isNotEmpty ? m.phase : m.venue),
                    trailing: Text(m.venue),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MatchDetailScreen(matchId: m.id),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
