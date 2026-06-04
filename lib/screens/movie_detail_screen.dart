import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/mock_api.dart';
import '../widgets/movieCard.dart';

class MovieDetailScreen extends StatelessWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    final movie = getMovieById(movieId);
    final recommendations = getAllMovies()
        .where((m) => m.id != movieId)
        .toList();

    return Scaffold(
      body: Stack(
        children: [
          ListView.builder(
        itemCount: 3 + recommendations.length * 1000,
        itemBuilder: (context, index) {
          if (index == 0) return _Hero(movie: movie);
          if (index == 1) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Text(movie.synopsis),
            );
          }
          if (index == 2) {
            return const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text('Recommandations', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            );
          }
          final rec = recommendations[(index - 3) % recommendations.length];
          return Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: SizedBox(
              height: 180,
              child: MovieCard(
                movie: rec,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MovieDetailScreen(movieId: rec.id),
                  ),
                ),
              ),
            ),
          );
        },
      ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final Movie movie;

  const _Hero({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 380,
          width: double.infinity,
          child: Image.network(
            movie.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: Colors.grey.shade800,
              child: const Icon(Icons.movie, color: Colors.white38, size: 64),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: Text(
            movie.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
