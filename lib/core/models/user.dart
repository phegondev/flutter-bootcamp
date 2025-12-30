/// The [User] class represents the authenticated person using the application.
class User {
  // A unique identifier (UUID) generated during registration
  final String id;

  // The display name of the user (e.g., "Mary")
  final String name;

  // The unique email address used for login
  final String email;

  // The plain-text password (stored locally for simple authentication validation)
  final String? password;

  // The local file path to the user's selected profile picture
  final String? profileImagePath;

  /// Constructor: All fields are required except [password] and [profileImagePath],
  /// as a user might be loaded without security credentials or an image.
  User({
    required this.id,
    required this.name,
    required this.email,
    this.password,
    this.profileImagePath,
  });

  /// Serialization: Converts the User object into a Map structure.
  /// This is necessary because SharedPreferences can only store primitive types like Strings.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'profileImagePath': profileImagePath,
    };
  }

  /// Deserialization: A factory constructor that takes a JSON Map and recreates a User instance.
  /// Includes null-safety checks (?? '') to prevent the app from crashing if data is missing.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'],
      profileImagePath: json['profileImagePath'],
    );
  }

  /* 
    Creates a copy of the current [User] with specific fields replaced by non-null values.
    Since this class is immutable (fields are 'final'), we use the "copy-and-write" 
    pattern. This allows us to emit a new state in Riverpod without mutating the 
    existing instance, ensuring predictable state transitions. 
    //this will be used whenever you need to update a piece of information about the user without replacing the entire object
  */
  User copyWith({
    String? name,
    String? email,
    String? password,
    String? profileImagePath,
  }) {
    return User(
      id: id, // The ID of a user should never change
      name:
          name ??
          this.name, // Use the new name if provided, otherwise keep the current one
      email: email ?? this.email,
      password: password ?? this.password,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }
}
