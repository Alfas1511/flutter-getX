class ParentModel {
  final int id;
  final String parentPhone;
  final bool parentStatus;
  final String? createdAt;
  final String? updatedAt;
  final dynamic createdBy;
  final ParentInfo? parentInfo;

  ParentModel({
    required this.id,
    required this.parentPhone,
    required this.parentStatus,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.parentInfo,
  });

  factory ParentModel.fromJson(Map<String, dynamic> json) {
    return ParentModel(
      id: json['id'] ?? 0,
      parentPhone: json['parent_phone'] ?? '',
      parentStatus: json['parent_status'] ?? false,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdBy: json['created_by'],
      parentInfo: json['parent_info'] != null
          ? ParentInfo.fromJson(json['parent_info'])
          : null,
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
      'parent_info': parentInfo?.toJson(),
    };
  }
}

class ParentInfo {
  final int id;
  final int parentUserId;
  final String fatherName;
  final String fatherEmail;
  final String fatherOccupation;
  final String? fatherImage;
  final String motherName;
  final String motherEmail;
  final String motherPhone;
  final String motherOccupation;
  final String? motherImage;
  final String? createdAt;
  final String? updatedAt;
  final dynamic createdBy;

  ParentInfo({
    required this.id,
    required this.parentUserId,
    required this.fatherName,
    required this.fatherEmail,
    required this.fatherOccupation,
    this.fatherImage,
    required this.motherName,
    required this.motherEmail,
    required this.motherPhone,
    required this.motherOccupation,
    this.motherImage,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
  });

  factory ParentInfo.fromJson(Map<String, dynamic> json) {
    return ParentInfo(
      id: json['id'] ?? 0,
      parentUserId: json['parent_user_id'] ?? 0,
      fatherName: json['father_name'] ?? '',
      fatherEmail: json['father_email'] ?? '',
      fatherOccupation: json['father_occupation'] ?? '',
      fatherImage: json['father_image'],
      motherName: json['mother_name'] ?? '',
      motherEmail: json['mother_email'] ?? '',
      motherPhone: json['mother_phone'] ?? '',
      motherOccupation: json['mother_occupation'] ?? '',
      motherImage: json['mother_image'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdBy: json['created_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_user_id': parentUserId,
      'father_name': fatherName,
      'father_email': fatherEmail,
      'father_occupation': fatherOccupation,
      'father_image': fatherImage,
      'mother_name': motherName,
      'mother_email': motherEmail,
      'mother_phone': motherPhone,
      'mother_occupation': motherOccupation,
      'mother_image': motherImage,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'created_by': createdBy,
    };
  }
}
