class UserModel {
  final String studentId;
  final String name;
  final String email;
  final String phone;
  final String location;
  final DateTime memberSince;
  final double totalSaved;
  final double totalInvested;
  final int groupCount;

  const UserModel({
    required this.studentId,
    required this.name,
    this.email = '',
    this.phone = '',
    this.location = '',
    required this.memberSince,
    this.totalSaved = 0,
    this.totalInvested = 0,
    this.groupCount = 0,
  });

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';

  UserModel copyWith({
    String? studentId,
    String? name,
    String? email,
    String? phone,
    String? location,
    DateTime? memberSince,
    double? totalSaved,
    double? totalInvested,
    int? groupCount,
  }) {
    return UserModel(
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      memberSince: memberSince ?? this.memberSince,
      totalSaved: totalSaved ?? this.totalSaved,
      totalInvested: totalInvested ?? this.totalInvested,
      groupCount: groupCount ?? this.groupCount,
    );
  }
}
