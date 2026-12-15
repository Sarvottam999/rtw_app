import 'package:flutter/foundation.dart';

class UserProfile {
  const UserProfile({
    required this.name,
    required this.impactPoints,
    required this.badgeTitle,
  });
  final String name;
  final int impactPoints;
  final String badgeTitle;
}

class ProfileProvider extends ChangeNotifier {
  // Sample user from the design.
  final UserProfile user = const UserProfile(
    name: 'Neha Patil',
    impactPoints: 15,
    badgeTitle: 'Green Initiator',
  );
}
