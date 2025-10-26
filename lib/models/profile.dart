class Profile {
  final String id;
  final String name;
  final String title;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final String profileImage;
  final Map<String, String> socialLinks;
  final DateTime createdAt;
  final DateTime updatedAt;

  Profile({
    required this.id,
    required this.name,
    required this.title,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.profileImage,
    required this.socialLinks,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'title': title,
    'bio': bio,
    'email': email,
    'phone': phone,
    'location': location,
    'profileImage': profileImage,
    'socialLinks': socialLinks,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    id: json['id'] as String,
    name: json['name'] as String,
    title: json['title'] as String,
    bio: json['bio'] as String,
    email: json['email'] as String,
    phone: json['phone'] as String,
    location: json['location'] as String,
    profileImage: json['profileImage'] as String,
    socialLinks: Map<String, String>.from(json['socialLinks'] as Map),
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Profile copyWith({
    String? id,
    String? name,
    String? title,
    String? bio,
    String? email,
    String? phone,
    String? location,
    String? profileImage,
    Map<String, String>? socialLinks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Profile(
    id: id ?? this.id,
    name: name ?? this.name,
    title: title ?? this.title,
    bio: bio ?? this.bio,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    location: location ?? this.location,
    profileImage: profileImage ?? this.profileImage,
    socialLinks: socialLinks ?? this.socialLinks,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
