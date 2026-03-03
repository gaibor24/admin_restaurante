import 'package:admin_app/data/data.dart';
import 'package:admin_app/domain/modals/orders/order_entity_model.dart';
import 'package:admin_app/domain/modals/products/product_category_entity_model.dart';
import 'package:admin_app/domain/modals/products/product_entity_model.dart';
import 'package:admin_app/domain/modals/user/user_entity_model.dart';
import 'package:admin_app/domain/repositories/orders_repository.dart';
import 'package:admin_app/domain/repositories/products_repository.dart';
import 'package:admin_app/domain/repositories/staff_repository.dart';
import 'package:admin_app/domain/repositories/user_repository.dart';
import 'package:admin_app/presentation/presentation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/events/socket_data.dart';
import '../../domain/modals/orders/orders_model.dart';

part 'generic_state.dart';

class GenericCubit extends Cubit<GenericState> {
  GenericCubit(
    this.staffRepository,
    this.productsRepository,
    this.ordersRepository,
    this.userRepository,
  ) : super(GenericState());

  final UserRepository userRepository;
  final StaffRepository staffRepository;
  final ProductsRepository productsRepository;
  final OrdersRepository ordersRepository;

  final SocketData _socketData = SocketData();

  void getToken() async {
    emit(const GenericState());

    final userId = await TokenRepository().getAccessToken();

    if (userId.isNotEmpty) {
      await Future.delayed(const Duration(seconds: 3));
      emit(state.copyWith(tokenStatus: TokenStatus.tokenExists));
    } else {
      await Future.delayed(const Duration(seconds: 3));
      emit(state.copyWith(tokenStatus: TokenStatus.noTokenExists));
    }
  }

  Future<bool> getProfile() async {
    final response = await userRepository.getUser();
    return response.fold((l) => false, (r) {
      emit(state.copyWith(user: r.user));
      return true;
    });
  }

  void getStaff() async {
    emit(state.copyWith(staffStatus: StatusPage.loading));

    await Future.delayed(const Duration(seconds: 2));

    final response = await staffRepository.getStaff();

    response.fold(
      (l) {
        emit(state.copyWith(staffStatus: StatusPage.error));
      },
      (r) {
        emit(state.copyWith(staffStatus: StatusPage.complete, staff: r.staff));
      },
    );
  }

  void getCategories() async {
    emit(state.copyWith(categoriesStatus: StatusPage.loading));

    await Future.delayed(const Duration(seconds: 2));

    final response = await productsRepository.getCategories();

    response.fold(
      (l) {
        emit(state.copyWith(categoriesStatus: StatusPage.error));
      },
      (r) {
        emit(
          state.copyWith(
            categoriesStatus: StatusPage.complete,
            categories: r.categories,
          ),
        );
      },
    );
  }

  void init() async {
    await getOrders().then((value) {
      if (value) {
        initSocket();
      }
    });
  }

  Future<bool> getOrders() async {
    final response = await ordersRepository.getHistory();

    return response.fold((l) => false, (r) {
      emit(state.copyWith(orders: r.orders));
      return true;
    });
  }

  void initSocket() async {
    await Future.delayed(const Duration(seconds: 1));

    _socketData.onConnected = () {
      emit(state.copyWith(ordersStatus: StatusPage.complete));
    };

    _socketData.onDisconnected = () {};

    _socketData.onOrderReceived = (event) {
      final model = OrdersModel.fromMap(event);

      // Copia segura de la lista
      List<OrderEntityModel> updatedOrders = [...state.orders];

      // --- 1) NUEVO PEDIDO --- //
      if (model.order != null) {
        // Evitar duplicados
        updatedOrders.removeWhere((e) => e.id == model.order!.id);

        // Agregar al inicio
        updatedOrders.insert(0, model.order!);

        emit(state.copyWith(orders: updatedOrders));
        return;
      }

      // --- 2) ACTUALIZACIÓN DE ESTADO --- //
      if (model.orderId.isNotEmpty) {
        final index = updatedOrders.indexWhere((e) => e.id == model.orderId);

        if (index != -1) {
          final order = updatedOrders[index];

          // Crear nuevo objeto con estado actualizado
          OrderEntityModel updatedOrder = order.copyWith(status: model.status);

          if (model.updatedAt.isNotEmpty) {
            updatedOrder = updatedOrder.copyWith(updatedAt: model.updatedAt);
          }

          // Eliminar vieja versión
          updatedOrders.removeAt(index);

          // Poner al inicio de la lista
          updatedOrders.insert(0, updatedOrder);

          print('Actualización recibida: ${updatedOrder.id}');
        }

        emit(state.copyWith(orders: updatedOrders));
        return;
      }
    };

    _socketData.connect();
  }

  void closeSocket() {
    _socketData.disconnect();
  }
}
