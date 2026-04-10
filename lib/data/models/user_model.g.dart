// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'],
  name: json['name'] as String,
  email: json['email'] as String,
  username: json['username'] as String?,
  phone: json['phone'] as String?,
  gender: json['gender'] as String?,
  imageUrl: json['imageUrl'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  role: json['role'] as String?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'username': instance.username,
      'phone': instance.phone,
      'gender': instance.gender,
      'imageUrl': instance.imageUrl,
      'dateOfBirth': instance.dateOfBirth,
      'role': instance.role,
    };
