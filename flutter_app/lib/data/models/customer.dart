class Customer {
  final String customerId;
  final String name;
  final int age;
  final String phone;
  final String? email;
  final String city;
  final String? address;
  final String kycStatus;
  final int? creditScore;
  final double? preApprovedLimit;

  Customer({
    required this.customerId,
    required this.name,
    required this.age,
    required this.phone,
    this.email,
    required this.city,
    this.address,
    required this.kycStatus,
    this.creditScore,
    this.preApprovedLimit,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      customerId: json['customer_id'] ?? '',
      name: json['name'] ?? '',
      age: json['age'] ?? 0,
      phone: json['phone'] ?? '',
      email: json['email'],
      city: json['city'] ?? '',
      address: json['address'],
      kycStatus: json['kyc_status'] ?? 'pending',
      creditScore: json['credit_score'],
      preApprovedLimit: json['pre_approved_limit'] != null
          ? (json['pre_approved_limit'] as num).toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customerId,
      'name': name,
      'age': age,
      'phone': phone,
      'email': email,
      'city': city,
      'address': address,
      'kyc_status': kycStatus,
      'credit_score': creditScore,
      'pre_approved_limit': preApprovedLimit,
    };
  }
}

