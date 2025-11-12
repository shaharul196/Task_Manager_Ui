class UserModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String? password;
  final String? photo;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.password,
    required this.photo,

  });

  factory UserModel.fromJson(Map<String, dynamic> jsonData,) {
    // TODO Json hote dart object a convert korlam
    return UserModel(
      id: jsonData['_id'],
      email: jsonData['email'],
      firstName: jsonData['firstName'],
      lastName: jsonData['lastName'],
      mobile: jsonData['mobile'],
      password:jsonData['password'],
      photo: jsonData['photo'],
    );
  }

  String get fullName{
    return '$firstName $lastName';
}

  Map<String, dynamic> toJson() {
    // TODO dart object hote json a convert korlam
    return {
      '_id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'mobile': mobile,
      'password': password,
      'photo': photo,
    };
  }
}

// "data": {
// "email": "dada@gmail.com",
// "firstName": "abwefc",
// "lastName": "afwbc",
// "mobile": "017777777777",
// "password": "123456",
// "createdDate": "2025-10-02T06:21:41.011Z",
// "_id": "68e36662880cc5d30a2f852c"
// }
