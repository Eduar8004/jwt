// To parse this JSON data, do
//
//     final noAutorizadoModel = noAutorizadoModelFromJson(jsonString);

import 'dart:convert';

NoAutorizadoModel noAutorizadoModelFromJson(String str) =>
    NoAutorizadoModel.fromJson(json.decode(str));

String noAutorizadoModelToJson(NoAutorizadoModel data) =>
    json.encode(data.toJson());

class NoAutorizadoModel {
  String message;
  int statusCode;

  NoAutorizadoModel({required this.message, required this.statusCode});

  factory NoAutorizadoModel.fromJson(Map<String, dynamic> json) =>
      NoAutorizadoModel(
        message: json["message"],
        statusCode: json["statusCode"],
      );

  Map<String, dynamic> toJson() => {
    "message": message,
    "statusCode": statusCode,
  };
}
