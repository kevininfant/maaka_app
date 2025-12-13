import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/order_repository.dart';
import '../../data/models/order_detail_model.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository repository;
  OrderDetailModel? _currentOrder;

  OrderBloc({required this.repository}) : super(OrderInitial()) {
    on<LoadOrder>(_onLoadOrder);
    on<ConfirmArrival>(_onConfirmArrival);
    on<SubmitQuotation>(_onSubmitQuotation);
    on<ProceedToDelivery>(_onProceedToDelivery);
    on<CompleteOrder>(_onCompleteOrder);
  }

  Future<void> _onLoadOrder(LoadOrder event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    try {
      final order = await repository.getOrder(event.orderId);
      _currentOrder = order;
      emit(OrderPickupState(order));
    } catch (e) {
      emit(OrderError("Failed to load order"));
    }
  }

  void _onConfirmArrival(ConfirmArrival event, Emitter<OrderState> emit) {
    if (_currentOrder != null) {
      emit(OrderQuotationState(_currentOrder!));
    }
  }

  Future<void> _onSubmitQuotation(SubmitQuotation event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    try {
      if (_currentOrder != null) {
        final success = await repository.submitQuotation(_currentOrder!.orderId, event.items, event.totalAmount);
        if (success) {
           _currentOrder = _currentOrder!.copyWith(items: event.items, status: 'Approved');
           emit(OrderApprovedState(_currentOrder!));
        } else {
           emit(OrderError("Failed to submit quotation"));
        }
      }
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }

  void _onProceedToDelivery(ProceedToDelivery event, Emitter<OrderState> emit) {
    if (_currentOrder != null) {
       _currentOrder = _currentOrder!.copyWith(status: 'Out for Delivery');
       emit(OrderDeliveryState(_currentOrder!));
    }
  }

  Future<void> _onCompleteOrder(CompleteOrder event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    try {
      if (_currentOrder != null) {
        final success = await repository.markDelivered(_currentOrder!.orderId);
         if (success) {
           emit(OrderCompletedState(_currentOrder!, 150.0)); // Mock earnings
         } else {
           emit(OrderError("Failed to complete delivery"));
         }
      }
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }
}
