import 'package:flutter/material.dart';

class CandidateCard extends StatelessWidget {
  final String name;
  final int votes;
  final VoidCallback onVote;
  final VoidCallback onReset;

  const CandidateCard({
    super.key,
    required this.name,
    required this.votes,
    required this.onVote,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("$name: $votes votos", style: const TextStyle(fontSize: 18)),
            Row(
              children: [
                ElevatedButton(onPressed: onVote, child: const Text("Votar")),
                const SizedBox(width: 8),
                OutlinedButton(onPressed: onReset, child: const Text("Zerar")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
