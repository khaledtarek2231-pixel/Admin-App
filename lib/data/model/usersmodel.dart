class UserModel {
  final int usersId;
  final String usersName;
  final String usersPhone;
  final String usersEmail;
  final int usersVerifyCode;
  final int usersApprove;
  final String usersCreate;

  UserModel({
    required this.usersId,
    required this.usersName,
    required this.usersPhone,
    required this.usersEmail,
    required this.usersVerifyCode,
    required this.usersApprove,
    required this.usersCreate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      usersId: json['users_id'],
      usersName: json['users_name'],
      usersPhone: json['users_phone'],
      usersEmail: json['users_email'],
      usersVerifyCode: json['users_verifycode'],
      usersApprove: json['users_approve'],
      usersCreate: json['users_create'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'users_id': usersId,
      'users_name': usersName,
      'users_phone': usersPhone,
      'users_email': usersEmail,
      'users_verifycode': usersVerifyCode,
      'users_approve': usersApprove,
      'users_create': usersCreate,
    };
  }
}
