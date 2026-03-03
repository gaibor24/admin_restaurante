import 'package:admin_app/domain/modals/media/photo_entity_model.dart';
import 'package:admin_app/domain/repositories/staff_repository.dart';
import 'package:admin_app/presentation/presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_staff_state.dart';

class AddStaffCubit extends Cubit<AddStaffState> {
  AddStaffCubit(this.staffRepository) : super(AddStaffState());

  final StaffRepository staffRepository;

  void onChangeImage(PhotoEntityModel value) {
    emit(state.copyWith(photo: value));
  }

  void onChangeFirstName(String value, bool isValid) {
    emit(state.copyWith(firstName: value));
  }

  void onChangeLastName(String value, bool isValid) {
    emit(state.copyWith(lastName: value));
  }

  void onChangePhone(String value, bool isValid) {
    emit(state.copyWith(phone: value));
  }

  void onChangeEmail(String value, bool isValid) {
    emit(state.copyWith(email: value));
  }

  void addStaff() async {
    emit(state.copyWith(status: StatusPage.loading));

    final message = _textError();

    if (message.isNotEmpty) {
      emit(state.copyWith(status: StatusPage.error, textError: message));
      return;
    }

    final response = await staffRepository.addStaff(
      email: state.email,
      firstName: state.firstName,
      lastName: state.lastName,
      phone: state.phone,
      photo: state.photo!,
    );

    response.fold(
      (l) {
        emit(state.copyWith(status: StatusPage.error, textError: l.message));
      },
      (r) {
        emit(state.copyWith(status: StatusPage.complete));
      },
    );
  }

  String _textError() {
    if (state.photo == null) {
      return "La imagen es obligatoria.";
    }

    if (state.firstName.trim().isEmpty) {
      return "El nombre es obligatorio.";
    }

    if (state.lastName.trim().isEmpty) {
      return "El apellido es obligatorio.";
    }

    if (state.phone.trim().isEmpty) {
      return "El teléfono es obligatorio.";
    }

    if (state.email.trim().isEmpty) {
      return "El email es obligatorio.";
    }

    // Si todo está bien → no hay error
    return "";
  }
}
