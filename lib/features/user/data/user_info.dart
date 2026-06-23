class UserInfo {
  const UserInfo({
    required this.id,
    required this.username,
    required this.email,
    required this.createAt,
  });

  final String id;
  final String username;
  final String email;
  final DateTime? createAt;

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: '${json['id'] ?? ''}',
      username: '${json['username'] ?? ''}',
      email: '${json['email'] ?? ''}',
      createAt: DateTime.tryParse('${json['createAt'] ?? ''}'),
    );
  }
}
