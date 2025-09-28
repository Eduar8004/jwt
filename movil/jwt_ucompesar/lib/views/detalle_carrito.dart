import 'package:flutter/material.dart';
import 'package:jwt_ucompesar/models/products_model.dart';

class DetalleCarritoView extends StatefulWidget {
  final EncryptTokenModel? producto;
  const DetalleCarritoView({super.key, this.producto});

  @override
  State<DetalleCarritoView> createState() => _DetalleCarritoViewState();
}

class _DetalleCarritoViewState extends State<DetalleCarritoView> {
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
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Descripción :${widget.producto!.description}',
                  textAlign: TextAlign.justify,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
