import 'package:json_annotation/json_annotation.dart';
import 'package:sipb/features/auth/domain/entities/user_entity.dart';

part 'user_model.g.dart';

@JsonSerializable()
class RegisterUser extends RegisterUserEntity {
  RegisterUser({
    required super.email,
    required super.name,
    @JsonKey(name: "no_telp") required super.noTelp,
    super.password,
  });

  factory RegisterUser.fromJson(Map<String, dynamic> json) =>
      _$RegisterUserFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterUserToJson(this);
}

@JsonSerializable()
class LoginRequest extends LoginRequestEntity {
  LoginRequest({required super.email, required super.password});

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class LoginResponse extends LoginResponseEntity {
  LoginResponse({
    required super.id,
    required super.email,
    required super.name,
    required super.role,
    required super.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable()
class ProfileResponse extends ProfileEntity {
  ProfileResponse({
    required super.id,
    required super.email,
    required super.name,
    @JsonKey(name: "no_telp") required super.noTelp,
    required super.role,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileResponseToJson(this);
}
