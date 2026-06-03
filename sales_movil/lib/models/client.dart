class Client {
  final dynamic id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String address;
  final bool? isActive;

  Client(
      this.id,
      this.firstName,
      this.lastName,
      this.email,
      this.phone,
      this.address, {
        this.isActive,
      });

  String get fullName {
    final name = '$firstName $lastName'.trim();
    return name.isEmpty ? 'Sin nombre' : name;
  }

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      json['id'],
      json['firstName'] ?? '',
      json['lastName'] ?? '',
      json['email'] ?? '',
      json['phone'] ?? '',
      json['address'] ?? '',
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'address': address,
    };
  }
}