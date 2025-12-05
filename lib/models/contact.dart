class Contact {
  final int? id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? phone;
  final String? address;
  final String? notes;
  final int friendRating; // 1-5 stars
  final int enemyRating; // 1-5 stars
  final int hotnessRating; // 1-10
  final bool isDTF;
  final DateTime createdAt;
  final DateTime updatedAt;

  Contact({
    this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.phone,
    this.address,
    this.notes,
    this.friendRating = 0,
    this.enemyRating = 0,
    this.hotnessRating = 0,
    this.isDTF = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  String get fullName => '$firstName $lastName'.trim();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'address': address,
      'notes': notes,
      'friendRating': friendRating,
      'enemyRating': enemyRating,
      'hotnessRating': hotnessRating,
      'isDTF': isDTF ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'] as int?,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      email: map['email'] as String?,
      phone: map['phone'] as String?,
      address: map['address'] as String?,
      notes: map['notes'] as String?,
      friendRating: map['friendRating'] as int? ?? 0,
      enemyRating: map['enemyRating'] as int? ?? 0,
      hotnessRating: map['hotnessRating'] as int? ?? 0,
      isDTF: (map['isDTF'] as int? ?? 0) == 1,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  Contact copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? address,
    String? notes,
    int? friendRating,
    int? enemyRating,
    int? hotnessRating,
    bool? isDTF,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Contact(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      friendRating: friendRating ?? this.friendRating,
      enemyRating: enemyRating ?? this.enemyRating,
      hotnessRating: hotnessRating ?? this.hotnessRating,
      isDTF: isDTF ?? this.isDTF,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  String toString() {
    return 'Contact{id: $id, name: $fullName, friend: $friendRating, enemy: $enemyRating, hotness: $hotnessRating, dtf: $isDTF}';
  }
}
