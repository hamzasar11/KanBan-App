class TaskData {
  int? id;
  String? title;
  String? notes;
  String? status;
  List<String>? tags;
  String? name;
  String? isoCountryNameCode;
  String? isoCode;
  String? phoneNumber;
  String? email;
  String? address;
  String? company;
  String? createdAt;
  String? updatedAt;

  TaskData({
    this.id,
    this.title,
    this.notes,
    this.status,
    this.tags,
    this.name,
    this.isoCountryNameCode,
    this.isoCode,
    this.phoneNumber,
    this.email,
    this.address,
    this.company,
    this.createdAt,
    this.updatedAt,
  });

  factory TaskData.fromJson(Map<String, dynamic> json) {
    return TaskData(
      id: json['id'],
      title: json['title'],
      notes: json['notes'],
      status: json['status'],
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      name: json['name'],
      isoCountryNameCode: json['iso_country_name_code'],
      isoCode: json['iso_code'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      address: json['address'],
      company: json['company'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'status': status,
      'tags': tags,
      'name': name,
      'iso_country_name_code': isoCountryNameCode,
      'iso_code': isoCode,
      'phone_number': phoneNumber,
      'email': email,
      'address': address,
      'company': company,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
