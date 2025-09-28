part of 'productos_cubit.dart';

class ProductosState extends Equatable {
  const ProductosState({
    this.elements,
    this.contador = 0,
    this.price = 0,
    this.separateProducts,
  });

  final List<EncryptTokenModel>? elements;
  final List<EncryptTokenModel>? separateProducts;
  final int contador;
  final int price;

  @override
  List<Object?> get props => [elements, contador, price, separateProducts];
  ProductosState copywitch({
    int? contador,
    int? price,
    List<EncryptTokenModel>? elements,
    List<EncryptTokenModel>? separateProducts,
  }) {
    return ProductosState(
      price: price ?? this.price,
      separateProducts: separateProducts ?? this.separateProducts,
      elements: elements ?? this.elements,
      contador: contador ?? this.contador,
    );
  }
}
