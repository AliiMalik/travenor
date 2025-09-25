class UserModel {
  final String uid;
  final String username;
  final String email;
  final List<String> bookings;
  final List<String> bookmarks;
  final DateTime createdAt;
  final String gender;

  UserModel(
      {required this.uid,
      required this.username,
      required this.email,
      this.bookings = const [],
      this.bookmarks = const [],
      required this.createdAt,
      required this.gender});

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'username': username,
      'email': email,
      'bookings': bookings,
      'bookmarks': bookmarks,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'gender': gender
    };
  }

  static UserModel fromMap(Map<dynamic, dynamic> map) {
    return UserModel(
        uid: map['uid'] ?? '',
        username: map['username'] ?? '',
        email: map['email'] ?? '',
        bookings: List<String>.from(map['bookings'] ?? []),
        bookmarks: List<String>.from(map['bookmarks'] ?? []),
        createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] ?? 0),
        gender: map['gender'] ?? 'Male');
  }
}
