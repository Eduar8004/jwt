import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jwt_ucompesar/bloc/cubit/productos_cubit.dart';
import 'package:jwt_ucompesar/data/repository.dart';
import 'package:jwt_ucompesar/models/products_model.dart';
import 'package:jwt_ucompesar/models/user_response_model.dart';
import 'package:jwt_ucompesar/views/detalle_carrito.dart';
import 'package:jwt_ucompesar/views/detalle_producto.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, this.usuario});

  final UserResponseModel? usuario;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Repository repository = Repository();
  int precio = 0;
  bool carritoFalse = false;
  String? photoPath;
  List<EncryptTokenModel> separateProducts = [];
  late ProductosCubit _productosCubit;
  @override
  void initState() {
    _productosCubit = ProductosCubit(repository);
    _productosCubit.getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _productosCubit,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Tienda virtual', style: TextStyle(color: Colors.white)),
              Text('\$$precio', style: TextStyle(color: Colors.white)),
              IconButton(
                icon: Icon(
                  Icons.shopping_cart,
                  color: carritoFalse ? Colors.white : Colors.grey,
                ),

                onPressed: () {
                  setState(() {
                    carritoFalse = !carritoFalse;
                  });
                },
              ),
            ],
          ),
          backgroundColor: Colors.red,
        ),
        body: carritoFalse ? shoppingCart() : body(),
      ),
    );
  }

  Widget body() {
    return BlocBuilder<ProductosCubit, ProductosState>(
      builder: (context, state) {
        return ListView.builder(
          itemCount: state.elements?.length,
          itemBuilder: (context, index) {
            return _listaWeb(state);
          },
        );
      },
    );
  }

  shoppingCart() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: separateProducts.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  // setState(() {
                  //   height = changeMyMovimients.sizeCardOn.value;
                  // });
                },
                child: DetalleCarritoView(producto: separateProducts[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _listaWeb(ProductosState state) {
    var size = MediaQuery.of(context).size;

    /*24 is for notification bar on Android*/
    final double itemHeight = (size.height - kToolbarHeight - 24) / 4;
    final double itemWidth = size.width / 3;
    return GridView.count(
      childAspectRatio: (itemWidth / itemHeight),
      controller: ScrollController(keepScrollOffset: false),
      shrinkWrap: true,
      // crossAxisCount is the number of columns
      crossAxisCount: 2,
      // This creates two columns with two items in each column
      children: List.generate(state.elements!.length, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: InkWell(
            onTap: () {
              setState(() {
                separateProducts.add(state.elements![index]);
                precio = precio + state.elements![index].price;
              });
            },
            child: DetalleProductoView(producto: state.elements?[index]),
          ),
        );
      }),
    );
  }
}
