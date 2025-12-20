import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/shop_model.dart';
import '../../data/repositories/shop_repository.dart';
import 'shop_event.dart';
import 'shop_state.dart';

export 'shop_event.dart';
export 'shop_state.dart';

// BLoC
class ShopBloc extends Bloc<ShopEvent, ShopState> {
  final ShopRepository shopRepository;
  List<ShopModel> _allShops = [];

  ShopBloc(this.shopRepository) : super(ShopInitial()) {
    on<LoadShopsEvent>(_onLoadShops);
    on<FilterShopsEvent>(_onFilterShops);
    on<LoadProductsEvent>(_onLoadProducts);
  }

  Future<void> _onLoadShops(LoadShopsEvent event, Emitter<ShopState> emit) async {
    emit(ShopLoading());
    try {
      _allShops = await shopRepository.getAllShops();
      emit(ShopLoaded(_allShops)); // Default Grocery implies showing all or filtered. For now show all.
    } catch (e) {
      emit(const ShopError("Failed to load shops"));
    }
  }

  void _onFilterShops(FilterShopsEvent event, Emitter<ShopState> emit) {
    if (state is ShopLoaded) {
      // In a real app this would filter _allShops by type. 
      // The mock data is all Grocery, so we just simulate state change.
      emit(ShopLoaded(_allShops, activeCategory: event.category)); 
    }
  }

  Future<void> _onLoadProducts(LoadProductsEvent event, Emitter<ShopState> emit) async {
    emit(ShopLoading());
    try {
      final products = await shopRepository.getProducts(event.category);
      emit(ShopProductsLoaded(products, event.category));
    } catch (e) {
      emit(const ShopError("Failed to load products"));
    }
  }
}
