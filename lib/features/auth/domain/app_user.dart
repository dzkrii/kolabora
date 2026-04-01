class AppProfile {
  const AppProfile({
    required this.id,
    required this.role,
    required this.fullName,
    this.avatarUrl,
    this.bio,
    this.phoneNumber,
    this.businessName,
    this.city = 'Medan',
    this.portfolioLinks = const [],
    this.categories = const [],
    this.avgRating = 0.0,
    this.ratingCount = 0,
  });

  final String id;
  final String role; // 'umkm' | 'kreator'
  final String fullName;
  final String? avatarUrl;
  final String? bio;
  final String? phoneNumber;
  final String? businessName;
  final String city;
  final List<Map<String, String>> portfolioLinks;
  final List<String> categories;
  final double avgRating;
  final int ratingCount;

  bool get isUmkm => role == 'umkm';
  bool get isKreator => role == 'kreator';

  String get displayName => isUmkm && businessName != null ? businessName! : fullName;

  factory AppProfile.fromJson(Map<String, dynamic> json) {
    return AppProfile(
      id: json['id'] as String,
      role: json['role'] as String,
      fullName: json['full_name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      bio: json['bio'] as String?,
      phoneNumber: json['phone_number'] as String?,
      businessName: json['business_name'] as String?,
      city: json['city'] as String? ?? 'Medan',
      portfolioLinks: (json['portfolio_links'] as List<dynamic>?)
              ?.map((e) => Map<String, String>.from(e as Map))
              .toList() ??
          [],
      categories:
          (json['categories'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      avgRating: (json['avg_rating'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['rating_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'full_name': fullName,
        'bio': bio,
        'phone_number': phoneNumber,
        'business_name': businessName,
        'city': city,
        'portfolio_links': portfolioLinks,
        'categories': categories,
      };

  AppProfile copyWith({
    String? fullName,
    String? avatarUrl,
    String? bio,
    String? phoneNumber,
    String? businessName,
    String? city,
    List<Map<String, String>>? portfolioLinks,
    List<String>? categories,
    double? avgRating,
    int? ratingCount,
  }) {
    return AppProfile(
      id: id,
      role: role,
      fullName: fullName ?? this.fullName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      businessName: businessName ?? this.businessName,
      city: city ?? this.city,
      portfolioLinks: portfolioLinks ?? this.portfolioLinks,
      categories: categories ?? this.categories,
      avgRating: avgRating ?? this.avgRating,
      ratingCount: ratingCount ?? this.ratingCount,
    );
  }
}
