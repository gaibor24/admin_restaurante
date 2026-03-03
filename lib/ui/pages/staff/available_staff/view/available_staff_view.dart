import 'package:admin_app/ui/cubit/generic_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/available_staff_content.dart';

class AvailableStaffView extends StatefulWidget {
  const AvailableStaffView({super.key});

  @override
  State<AvailableStaffView> createState() => _AvailableStaffViewState();
}

class _AvailableStaffViewState extends State<AvailableStaffView> {
  late GenericCubit genericCubit;

  @override
  void initState() {
    super.initState();
    genericCubit = context.read<GenericCubit>();
    genericCubit.getStaff();
  }

  @override
  Widget build(BuildContext context) {
    return AvailableStaffContent();
  }
}
