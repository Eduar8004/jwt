import 'package:bloc/bloc.dart';
import 'package:jwt_ucompesar/data/repository.dart';

import 'package:jwt_ucompesar/models/products_model.dart';
import 'package:equatable/equatable.dart';
part 'productos_state.dart';

class ProductosCubit extends Cubit<ProductosState> {
  ProductosCubit(this.repository) : super(ProductosState());

  final Repository repository;

  void getProducts() async {
    final q = await repository.serviceProducts();
    emit(state.copywitch(elements: q));
  }

  setContador() {
    emit(state.copywitch(contador: state.contador + 1));
  }

  setPrice(int price) {
    emit(state.copywitch(price: state.price + price));
  }

  setProducts(EncryptTokenModel product) {
    List<EncryptTokenModel> separateProducts = state.separateProducts ?? [];
    separateProducts.add(product);

    emit(state.copywitch(separateProducts: separateProducts));
  }

  getPrice() {
    return state.price;
  }
}
