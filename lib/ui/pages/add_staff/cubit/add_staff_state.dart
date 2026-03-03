// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'add_staff_cubit.dart';

class AddStaffState extends Equatable {
  const AddStaffState({
    this.email = '',
    this.firstName = '',
    this.lastName = '',
    this.phone = '',
    this.photo,
    this.status = StatusPage.initial,
    this.textError = '',
  });

  final String email;
  final String firstName;
  final String lastName;
  final String phone;

  final StatusPage status;
  final String textError;
  final PhotoEntityModel? photo;

  @override
  List<Object?> get props => [
    email,
    firstName,
    lastName,
    phone,
    textError,
    photo,
    status,
  ];

  AddStaffState copyWith({
    String? email,
    String? firstName,
    String? lastName,
    String? phone,
    StatusPage? status,
    String? textError,
    PhotoEntityModel? photo,
  }) {
    return AddStaffState(
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      status: status ?? this.status,
      textError: textError ?? this.textError,
      photo: photo ?? this.photo,
    );
  }
}
