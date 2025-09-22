import 'dart:io';

import 'package:flutter/material.dart';
import 'package:jwt_ucompesar/models/user_response_model.dart';
import 'package:jwt_ucompesar/views/imagen.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, this.usuario});

  final UserResponseModel? usuario;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String? photoPath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tienda virtual', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            textAlign: TextAlign.center,
            'Binvenido ${widget.usuario?.name}',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Center(
            child: SizedBox(
              height: 350,
              child:
                  photoPath != null
                      ? Image(
                        image: FileImage(File(photoPath!)),
                        fit: BoxFit.fill,
                      )
                      : Container(),
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            child: const Icon(Icons.image),
            onPressed: () async {
              final path = await CameraGalleryService().selectPhoto();
              if (path == null) return;
              setState(() {
                photoPath = path;
              });
            },
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            child: const Icon(Icons.camera_alt),
            onPressed: () async {
              final path = await CameraGalleryService().takePhoto();
              if (path == null) return;
              setState(() {
                photoPath = path;
              });
            },
          ),
        ],
      ),
    );
  }
}
