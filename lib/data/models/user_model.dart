import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    super.name,
    super.bio,
    super.profileImageUrl,
    required super.createdAt,
    super.bookmarkedVineyardIds,
    super.bookmarkedProducerIds,
    super.followingUserIds,
    super.followerUserIds,
    super.isPrivateProfile,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String?,
      bio: json['bio'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      bookmarkedVineyardIds: json['bookmarked_vineyard_ids'] != null
          ? List<String>.from(json['bookmarked_vineyard_ids'])
          : null,
      bookmarkedProducerIds: json['bookmarked_producer_ids'] != null
          ? List<String>.from(json['bookmarked_producer_ids'])
          : null,
      followingUserIds: json['following_user_ids'] != null
          ? List<String>.from(json['following_user_ids'])
          : null,
      followerUserIds: json['follower_user_ids'] != null
          ? List<String>.from(json['follower_user_ids'])
          : null,
      isPrivateProfile: json['is_private_profile'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'bio': bio,
      'profile_image_url': profileImageUrl,
      'created_at': createdAt.toIso8601String(),
      'bookmarked_vineyard_ids': bookmarkedVineyardIds,
      'bookmarked_producer_ids': bookmarkedProducerIds,
      'following_user_ids': followingUserIds,
      'follower_user_ids': followerUserIds,
      'is_private_profile': isPrivateProfile,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? bio,
    String? profileImageUrl,
    DateTime? createdAt,
    List<String>? bookmarkedVineyardIds,
    List<String>? bookmarkedProducerIds,
    List<String>? followingUserIds,
    List<String>? followerUserIds,
    bool? isPrivateProfile,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      bookmarkedVineyardIds: bookmarkedVineyardIds ?? this.bookmarkedVineyardIds,
      bookmarkedProducerIds: bookmarkedProducerIds ?? this.bookmarkedProducerIds,
      followingUserIds: followingUserIds ?? this.followingUserIds,
      followerUserIds: followerUserIds ?? this.followerUserIds,
      isPrivateProfile: isPrivateProfile ?? this.isPrivateProfile,
    );
  }
} 