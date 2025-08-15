part of 'checkout_bloc.dart';

@freezed
class CheckoutState with _$CheckoutState {
  const factory CheckoutState.initial() = _Initial;
  const factory CheckoutState.loading() = _Loading;
  const factory CheckoutState.error(String message) = _Error;
  const factory CheckoutState.success(
    List<OrderItemModel> products,
    int totalPrice,
    int totalQuantity,
    int deliveryCost,
  ) = _Success;
}
