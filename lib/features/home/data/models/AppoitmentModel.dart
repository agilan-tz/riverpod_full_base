import 'package:json_annotation/json_annotation.dart';

part 'AppoitmentModel.g.dart';

@JsonSerializable()
class appoitmentModel {
  int? id;
  String? orderId;
  int? providerId;
  Provider? provider;
  String? scheduleDate;
  String? startTime;
  String? endTime;
  int? consultationId;
  String? consultationType;
  int? scheduleStatus;
  String? token;
  num? customerAddressId;
  String? address;
  int? customerId;
  Customer? customer;
  String? appointmentType;
  Service? service;
  String? report;
  String? clinicDetails;
  String? consultantDetails;

  appoitmentModel(
      {this.id,
        this.orderId,
        this.providerId,
        this.provider,
        this.scheduleDate,
        this.startTime,
        this.endTime,
        this.consultationId,
        this.consultationType,
        this.scheduleStatus,
        this.token,
        this.customerAddressId,
        this.address,
        this.customerId,
        this.customer,
        this.appointmentType,
        this.service,
        this.report,
        this.clinicDetails,
        this.consultantDetails});


  factory appoitmentModel.fromJson(Map<String, dynamic> json) => _$appoitmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$appoitmentModelToJson(this);


}

class Provider {
  int? id;
  String? providerType;
  String? firstName;
  String? lastName;
  String? dateOfBirth;
  String? mobileNo;
  String? email;
  String? gender;
  Null? remark;
  int? status;
  Null? otp;
  Null? createdBy;
  Null? updatedBy;
  Null? deletedBy;
  Null? deletedAt;
  String? createdAt;
  String? updatedAt;
  int? cityId;
  int? providerId;
  String? maritalStatus;
  Null? emergencyMobile;
  Null? address;
  Null? landmark;
  String? image;
  Null? doctorate;
  String? specialization;
  int? experience;
  Null? licenceNo;
  Null? collegeName;
  Null? yearOfPassing;
  String? state;
  String? zipCode;
  String? country;
  Null? latitude;
  Null? longitude;
  double? rating;
  String? bloodGroup;
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? language;
  Null? cashfree;
  String? about;

  Provider(
      {this.id,
        this.providerType,
        this.firstName,
        this.lastName,
        this.dateOfBirth,
        this.mobileNo,
        this.email,
        this.gender,
        this.remark,
        this.status,
        this.otp,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.cityId,
        this.providerId,
        this.maritalStatus,
        this.emergencyMobile,
        this.address,
        this.landmark,
        this.image,
        this.doctorate,
        this.specialization,
        this.experience,
        this.licenceNo,
        this.collegeName,
        this.yearOfPassing,
        this.state,
        this.zipCode,
        this.country,
        this.latitude,
        this.longitude,
        this.rating,
        this.bloodGroup,
        this.addressLine1,
        this.addressLine2,
        this.city,
        this.language,
        this.cashfree,
        this.about});

  Provider.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    providerType = json['provider_type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    dateOfBirth = json['date_of_birth'];
    mobileNo = json['mobile_no'];
    email = json['email'];
    gender = json['gender'];
    remark = json['remark'];
    status = json['status'];
    otp = json['otp'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedBy = json['deleted_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    cityId = json['city_id'];
    providerId = json['provider_id'];
    maritalStatus = json['marital_status'];
    emergencyMobile = json['emergency_mobile'];
    address = json['address'];
    landmark = json['landmark'];
    image = json['image'];
    doctorate = json['doctorate'];
    specialization = json['specialization'];
    experience = json['experience'];
    licenceNo = json['licence_no'];
    collegeName = json['college_name'];
    yearOfPassing = json['year_of_passing'];
    state = json['state'];
    zipCode = json['zip_code'];
    country = json['country'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    rating = json['rating'];
    bloodGroup = json['blood_group'];
    addressLine1 = json['address_line1'];
    addressLine2 = json['address_line2'];
    city = json['city'];
    language = json['language'];
    cashfree = json['cashfree'];
    about = json['about'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['provider_type'] = this.providerType;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['date_of_birth'] = this.dateOfBirth;
    data['mobile_no'] = this.mobileNo;
    data['email'] = this.email;
    data['gender'] = this.gender;
    data['remark'] = this.remark;
    data['status'] = this.status;
    data['otp'] = this.otp;
    data['created_by'] = this.createdBy;
    data['updated_by'] = this.updatedBy;
    data['deleted_by'] = this.deletedBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['city_id'] = this.cityId;
    data['provider_id'] = this.providerId;
    data['marital_status'] = this.maritalStatus;
    data['emergency_mobile'] = this.emergencyMobile;
    data['address'] = this.address;
    data['landmark'] = this.landmark;
    data['image'] = this.image;
    data['doctorate'] = this.doctorate;
    data['specialization'] = this.specialization;
    data['experience'] = this.experience;
    data['licence_no'] = this.licenceNo;
    data['college_name'] = this.collegeName;
    data['year_of_passing'] = this.yearOfPassing;
    data['state'] = this.state;
    data['zip_code'] = this.zipCode;
    data['country'] = this.country;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['rating'] = this.rating;
    data['blood_group'] = this.bloodGroup;
    data['address_line1'] = this.addressLine1;
    data['address_line2'] = this.addressLine2;
    data['city'] = this.city;
    data['language'] = this.language;
    data['cashfree'] = this.cashfree;
    data['about'] = this.about;
    return data;
  }
}

class Customer {
  int? id;
  String? gMedId;
  String? firstName;
  String? lastName;
  String? dateOfBirth;
  String? gender;
  String? mobileNo;
  String? email;
  Null? address;
  String? bloodGroup;
  Null? medicalHistory;
  Null? allergies;
  Null? emergencyPhoneNumber;
  int? status;
  Null? createdBy;
  Null? updatedBy;
  Null? deletedBy;
  Null? deletedAt;
  String? createdAt;
  String? updatedAt;
  Null? password;
  String? imagePath;
  String? country;
  String? state;
  String? city;
  String? zipCode;
  String? referralCode;
  Null? referredBy;
  Null? maritalStatus;
  Null? parentId;
  Null? parentMobile;
  String? customerType;
  Null? relationshipType;
  Null? weight;
  Null? height;
  int? age;

  Customer(
      {this.id,
        this.gMedId,
        this.firstName,
        this.lastName,
        this.dateOfBirth,
        this.gender,
        this.mobileNo,
        this.email,
        this.address,
        this.bloodGroup,
        this.medicalHistory,
        this.allergies,
        this.emergencyPhoneNumber,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.password,
        this.imagePath,
        this.country,
        this.state,
        this.city,
        this.zipCode,
        this.referralCode,
        this.referredBy,
        this.maritalStatus,
        this.parentId,
        this.parentMobile,
        this.customerType,
        this.relationshipType,
        this.weight,
        this.height,
        this.age});

  Customer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gMedId = json['g_med_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    dateOfBirth = json['date_of_birth'];
    gender = json['gender'];
    mobileNo = json['mobile_no'];
    email = json['email'];
    address = json['address'];
    bloodGroup = json['blood_group'];
    medicalHistory = json['medical_history'];
    allergies = json['allergies'];
    emergencyPhoneNumber = json['emergency_phone_number'];
    status = json['status'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedBy = json['deleted_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    password = json['password'];
    imagePath = json['image_path'];
    country = json['country'];
    state = json['state'];
    city = json['city'];
    zipCode = json['zip_code'];
    referralCode = json['referral_code'];
    referredBy = json['referred_by'];
    maritalStatus = json['marital_status'];
    parentId = json['parent_id'];
    parentMobile = json['parent_mobile'];
    customerType = json['customer_type'];
    relationshipType = json['relationship_type'];
    weight = json['weight'];
    height = json['height'];
    age = json['age'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['g_med_id'] = this.gMedId;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['date_of_birth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    data['mobile_no'] = this.mobileNo;
    data['email'] = this.email;
    data['address'] = this.address;
    data['blood_group'] = this.bloodGroup;
    data['medical_history'] = this.medicalHistory;
    data['allergies'] = this.allergies;
    data['emergency_phone_number'] = this.emergencyPhoneNumber;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['updated_by'] = this.updatedBy;
    data['deleted_by'] = this.deletedBy;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['password'] = this.password;
    data['image_path'] = this.imagePath;
    data['country'] = this.country;
    data['state'] = this.state;
    data['city'] = this.city;
    data['zip_code'] = this.zipCode;
    data['referral_code'] = this.referralCode;
    data['referred_by'] = this.referredBy;
    data['marital_status'] = this.maritalStatus;
    data['parent_id'] = this.parentId;
    data['parent_mobile'] = this.parentMobile;
    data['customer_type'] = this.customerType;
    data['relationship_type'] = this.relationshipType;
    data['weight'] = this.weight;
    data['height'] = this.height;
    data['age'] = this.age;
    return data;
  }
}

class Service {
  int? id;
  String? category;
  String? name;
  String? description;
  String? image;
  String? icon;
  int? sortId;
  String? createdAt;
  String? updatedAt;

  Service(
      {this.id,
        this.category,
        this.name,
        this.description,
        this.image,
        this.icon,
        this.sortId,
        this.createdAt,
        this.updatedAt});

  Service.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    category = json['category'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    icon = json['icon'];
    sortId = json['sort_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category'] = this.category;
    data['name'] = this.name;
    data['description'] = this.description;
    data['image'] = this.image;
    data['icon'] = this.icon;
    data['sort_id'] = this.sortId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}