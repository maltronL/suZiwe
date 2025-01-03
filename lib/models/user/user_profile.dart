class UserProfile {
  final String id;
  final String name;
  final String currency;
  final String? phoneNumber;
  final String? location;
  final Map<String, dynamic> preferences;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserProfile({
    required this.id,
    required this.name,
    required this.currency,
    this.phoneNumber,
    this.location,
    Map<String, dynamic>? preferences,
    required this.createdAt,
    required this.updatedAt,
  }) : preferences = preferences ?? {};

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      currency: json['currency'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      location: json['location'] as String?,
      preferences: json['preferences'] as Map<String, dynamic>? ?? {},
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'currency': currency,
      'phoneNumber': phoneNumber,
      'location': location,
      'preferences': preferences,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  UserProfile copyWith({
    String? name,
    String? currency,
    String? phoneNumber,
    String? location,
    Map<String, dynamic>? preferences,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      currency: currency ?? this.currency,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      location: location ?? this.location,
      preferences: preferences ?? this.preferences,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
} 