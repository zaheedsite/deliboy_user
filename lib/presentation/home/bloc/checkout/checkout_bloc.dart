import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:deliboy_user/core/core.dart';
import 'package:deliboy_user/core/utils/radius.dart';
import 'package:deliboy_user/data/models/response/products_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/order_item_model.dart';

part 'checkout_event.dart';
part 'checkout_state.dart';
part 'checkout_bloc.freezed.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc() : super(const _Success([], 0, 0, 10000)) {
    on<_AddItem>((event, emit) {
      var currentState = state as _Success;

      List<OrderItemModel> newCheckout = [...currentState.products];
      emit(const _Loading());
      if (newCheckout.any((element) => element.product == event.product)) {
        var index = newCheckout.indexWhere(
          (element) => element.product == event.product,
        );
        newCheckout[index].quantity++;
      } else {
        newCheckout.add(OrderItemModel(product: event.product, quantity: 1));
      }

      int totalQuantity = 0;
      int totalPrice = 0;
      for (var element in newCheckout) {
        totalQuantity += element.quantity;
        totalPrice += element.quantity * element.product.price!;
      }

      emit(
        _Success(
          newCheckout,
          totalPrice,
          totalQuantity,
          currentState.deliveryCost,
        ),
      );
    });

    on<_RemoveItem>((event, emit) {
      var currentState = state as _Success;
      List<OrderItemModel> newCheckout = [...currentState.products];
      emit(const _Loading());
      if (newCheckout.any((element) => element.product == event.product)) {
        var index = newCheckout.indexWhere(
          (element) => element.product == event.product,
        );

        if (newCheckout[index].quantity == 1) {
          newCheckout.removeAt(index);
        } else {
          newCheckout[index].quantity--;
        }
      }

      int totalQuantity = 0;
      int totalPrice = 0;
      for (var element in newCheckout) {
        totalQuantity += element.quantity;
        totalPrice += element.quantity * element.product.price!;
      }

      emit(
        _Success(
          newCheckout,
          totalQuantity,
          totalPrice,
          currentState.deliveryCost,
        ),
      );
    });

    on<_Started>((event, emit) {
      emit(const _Loading());
      emit(const _Success([], 0, 0, 10000));
    });

    on<_UpdateDeliveryCost>((event, emit) {
      final currentState = state;
      if (currentState is _Success) {
        // Ambil koordinat
        final restaurantLat = double.parse(
          event.latlongRestaurant.split(',')[0],
        );
        final restaurantLng = double.parse(
          event.latlongRestaurant.split(',')[1],
        );
        final userLat = double.parse(event.latlongUser.split(',')[0]);
        final userLng = double.parse(event.latlongUser.split(',')[1]);

        // Hitung jarak (dalam km)
        final distance = RadiusCalculate.calculateDistance(
          restaurantLat,
          restaurantLng,
          userLat,
          userLng,
        );

        // Tarif per km = 2500
        final newDeliveryCost = distance.round() * 2500;

        // Emit hanya perubahan delivery cost, data produk tetap
        emit(
          _Success(
            currentState.products,
            currentState.totalPrice,
            currentState.totalQuantity,
            newDeliveryCost,
          ),
        );
      }
    });
  }
}
