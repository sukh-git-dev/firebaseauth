class UserModel {
  String name;
  String lastName;
  String phone;
  String email;
  String address;
  String pinCode;
  int isProvider;

  UserModel({
    required this.name,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.address,
    required this.pinCode,
    required this.isProvider,
  });
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "lastName": lastName,
      "phone": phone,
      "email": email,
      "address": address,
      "pin_code": pinCode,
      "isProvider": isProvider,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"],
      lastName: json["lastName"],
      phone: json["phone"],
      email: json["email"],
      address: json["address"],
      pinCode: json["pin_code"] ?? json["pinCode"] ?? "",
      isProvider: json["isProvider"],
    );
  }
}
