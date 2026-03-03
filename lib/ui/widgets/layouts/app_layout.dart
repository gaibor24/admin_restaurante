import 'package:admin_app/presentation/presentation.dart';
import 'package:admin_app/ui/cubit/generic_cubit.dart';
import 'package:admin_app/ui/pages/add_staff/view/add_staff_view.dart';
import 'package:admin_app/ui/pages/products/add_product/view/add_product_view.dart';
import 'package:admin_app/ui/pages/staff/available_staff/view/available_staff_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../pages/home/view/home_view.dart';
import '../../pages/products/products/view/products_view.dart';

enum AppSection {
  orders,
  staff,
  products,
  categories;

  String get value {
    switch (this) {
      case orders:
        return 'Pedidos';

      case staff:
        return 'Meseros';

      case products:
        return 'Productos';

      case categories:
        return 'Categorias';
    }
  }
}

class AppLayout extends StatefulWidget {
  const AppLayout({super.key});

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  late GenericCubit genericCubit;
  AppSection section = AppSection.values.first;

  @override
  void initState() {
    super.initState();
    genericCubit = context.read<GenericCubit>();
    genericCubit.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(section.value),
        centerTitle: true,
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
        actions: section == AppSection.orders
            ? null
            : [
                IconButton(
                  onPressed: () {
                    if (section == AppSection.staff) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AddStaffView()),
                      );
                    } else if (section == AppSection.products) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddProductView(),
                        ),
                      );
                    }
                  },
                  icon: Icon(Icons.add),
                ),
              ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Column(
              spacing: 10,
              children: [
                ...AppSection.values.map((e) {
                  final isSelected = e == section;

                  return ListTile(
                    onTap: () {
                      section = e;
                      setState(() {});
                      Navigator.pop(context);
                    },
                    tileColor: isSelected ? AppColors.primary : null,
                    title: Text(
                      e.value,
                      style: TextsStyle(context).bodyMedium.copyWith(
                        fontWeight: isSelected ? FontWeight.w800 : null,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
      body: child(),
    );
  }

  Widget child() {
    switch (section) {
      case AppSection.orders:
        return HomeView();

      case AppSection.staff:
        return AvailableStaffView();

      case AppSection.products:
        return ProductsView();

      case AppSection.categories:
        return Container();
    }
  }
}
