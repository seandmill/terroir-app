import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String? name;
  final String? bio;
  final String? profileImageUrl;
  final DateTime createdAt;
  final List<String>? bookmarkedVineyardIds;
  final List<String>? bookmarkedProducerIds;
  final List<String>? followingUserIds;
  final List<String>? followerUserIds;
  final bool isPrivateProfile;

  const User({
    required this.id,
    required this.email,
    this.name,
    this.bio,
    this.profileImageUrl,
    required this.createdAt,
    this.bookmarkedVineyardIds,
    this.bookmarkedProducerIds,
    this.followingUserIds,
    this.followerUserIds,
    this.isPrivateProfile = false,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        bio,
        profileImageUrl,
        createdAt,
        bookmarkedVineyardIds,
        bookmarkedProducerIds,
        followingUserIds,
        followerUserIds,
        isPrivateProfile,
      ];
} 