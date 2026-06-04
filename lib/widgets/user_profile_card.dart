import 'package:flutter/material.dart';
import '../models/user_profile.dart';

class UserProfileCard extends StatelessWidget {
  final UserProfile user;

  const UserProfileCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Avatar(url: user.avatarUrl, isPremium: user.isPremium),
          const SizedBox(height: 20),
          Text(
            user.fullName,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${user.age} ans',
            style: const TextStyle(fontSize: 14, color: Colors.black45),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: user.favoriteGenres
                .take(2)
                .map((genre) => _GenreChip(genre: genre))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String url;
  final bool isPremium;

  const _Avatar({required this.url, required this.isPremium});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isPremium ? const Color(0xFFFFD700) : const Color(0xFF2563EB),
              width: 3,
            ),
          ),
          child: CircleAvatar(
            radius: 48,
            backgroundImage: NetworkImage(url),
            backgroundColor: const Color(0xFFF1F5F9),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: isPremium
              ? Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  padding: const EdgeInsets.all(5),
                  child: const Icon(Icons.star_rounded, size: 14, color: Colors.white),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _GenreChip extends StatelessWidget {
  final String genre;

  const _GenreChip({required this.genre});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB).withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2563EB).withOpacity(0.25)),
      ),
      child: Text(
        genre,
        style: const TextStyle(
          color: Color(0xFF2563EB),
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
