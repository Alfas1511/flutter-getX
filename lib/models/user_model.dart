class UserModel {
  int id;
  String parentPhone;
  bool parentStatus;
  String? createdAt;
  String? updatedAt;
  dynamic createdBy;

  UserModel({
    required this.id,
    required this.parentPhone,
    required this.parentStatus,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      parentPhone: json['parent_phone'],
      parentStatus: json['parent_status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdBy: json['created_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_phone': parentPhone,
      'parent_status': parentStatus,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'created_by': createdBy,
    };
  }
}
