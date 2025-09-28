import 'package:flutter/material.dart';
import 'package:jwt_ucompesar/models/products_model.dart';

class DetalleProductoView extends StatefulWidget {
  final EncryptTokenModel? producto;
  const DetalleProductoView({super.key, this.producto});

  @override
  State<DetalleProductoView> createState() => _DetalleProductoViewState();
}

class _DetalleProductoViewState extends State<DetalleProductoView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: SizedBox(
          width: 100,
          child: Column(
            children: [
              Image.network(
                widget.producto!.category.image,
                height: 170,
                width: 170,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(widget.producto!.title),
              ),
              Text('Precio : \$${widget.producto!.price.toString()}'),
            ],
          ),
        ),
      ),
    );
  }
}
