import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieCard({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 200;
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              _Poster(imageUrl: movie.imageUrl),
              _Gradient(compact: compact),
              if (!compact) _Title(title: movie.title),
              _Badges(genre: movie.genre, minAge: movie.minAge),
              _PlayButton(onTap: onTap),
            ],
          ),
        );
      },
    );
  }
}

class _Poster extends StatelessWidget {
  final String imageUrl;

  const _Poster({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => ColoredBox(
          color: Colors.grey.shade800,
          child: const Center(child: Icon(Icons.movie, color: Colors.white38, size: 48)),
        ),
      ),
    );
  }
}

class _Gradient extends StatelessWidget {
  final bool compact;

  const _Gradient({required this.compact});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withOpacity(compact ? 0.5 : 0.75)],
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String title;

  const _Title({required this.title});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 52,
      left: 12,
      right: 12,
      child: Text(
        title,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          shadows: [Shadow(blurRadius: 8, color: Colors.black)],
        ),
      ),
    );
  }
}

class _Badges extends StatelessWidget {
  final String genre;
  final String minAge;

  const _Badges({required this.genre, required this.minAge});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 8,
      left: 8,
      right: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _Badge(label: genre, color: Colors.black45),
          _Badge(label: minAge, color: Colors.red.withOpacity(0.85)),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}

class _PlayButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _PlayButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Voir',
              style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
