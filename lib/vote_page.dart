import 'package:flutter/material.dart';
import 'candidate_card.dart';

class VotePage extends StatefulWidget {
  const VotePage({super.key});

  @override
  State<VotePage> createState() => _VotePageState();
}

class _VotePageState extends State<VotePage> {
  // Lista de votos (3 candidatos)
  final List<int> _votes = [0, 0, 0];

  // Votar em um candidato
  void _vote(int index) {
    setState(() {
      _votes[index]++;
    });
  }

  // Resetar apenas 1 candidato
  void _resetCandidate(int index) {
    setState(() {
      _votes[index] = 0;
    });
  }

  // Resetar todos os candidatos
  void _resetAll() {
    setState(() {
      for (var i = 0; i < _votes.length; i++) {
        _votes[i] = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final candidates = ["Candidato A", "Candidato B", "Candidato C"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Placar de Votação"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Resetar todos",
            onPressed: _resetAll,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: List.generate(
            candidates.length,
            (index) => CandidateCard(
              name: candidates[index],
              votes: _votes[index],
              onVote: () => _vote(index),
              onReset: () => _resetCandidate(index),
            ),
          ),
        ),
      ),
    );
  }
}
