// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AppoitmentModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

appoitmentModel _$appoitmentModelFromJson(Map<String, dynamic> json) =>
    appoitmentModel(
      id: (json['id'] as num?)?.toInt(),
      orderId: json['orderId'] as String?,
      providerId: (json['providerId'] as num?)?.toInt(),
      provider: json['provider'] == null
          ? null
          : Provider.fromJson(json['provider'] as Map<String, dynamic>),
      scheduleDate: json['scheduleDate'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      consultationId: (json['consultationId'] as num?)?.toInt(),
      consultationType: json['consultationType'] as String?,
      scheduleStatus: (json['scheduleStatus'] as num?)?.toInt(),
      token: json['token'] as String?,
      customerAddressId: json['customerAddressId'] as num?,
      address: json['address'] as String?,
      customerId: (json['customerId'] as num?)?.toInt(),
      customer: json['customer'] == null
          ? null
          : Customer.fromJson(json['customer'] as Map<String, dynamic>),
      appointmentType: json['appointmentType'] as String?,
      service: json['service'] == null
          ? null
          : Service.fromJson(json['service'] as Map<String, dynamic>),
      report: json['report'] as String?,
      clinicDetails: json['clinicDetails'] as String?,
      consultantDetails: json['consultantDetails'] as String?,
    );

Map<String, dynamic> _$appoitmentModelToJson(appoitmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'providerId': instance.providerId,
      'provider': instance.provider,
      'scheduleDate': instance.scheduleDate,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'consultationId': instance.consultationId,
      'consultationType': instance.consultationType,
      'scheduleStatus': instance.scheduleStatus,
      'token': instance.token,
      'customerAddressId': instance.customerAddressId,
      'address': instance.address,
      'customerId': instance.customerId,
      'customer': instance.customer,
      'appointmentType': instance.appointmentType,
      'service': instance.service,
      'report': instance.report,
      'clinicDetails': instance.clinicDetails,
      'consultantDetails': instance.consultantDetails,
    };
