import 'package:hive/hive.dart';

part 'car_rental_model.g.dart';

@HiveType(typeId: 0)
class CarRentalModel {
  @HiveField(1)
  final String name;
  @HiveField(2)
  final int price;
  @HiveField(3)
  final int fuel;
  @HiveField(4)
  final bool ac;
  @HiveField(5)
  final bool isAuto;
  @HiveField(6)
  final String type;
  @HiveField(7)
  final String image;
  @HiveField(8)
  final bool isAvailable;

  CarRentalModel({
    required this.name,
    required this.price,
    required this.fuel,
    required this.ac,
    required this.isAuto,
    required this.type,
    required this.image,
    required this.isAvailable,
  });

  factory CarRentalModel.fromJson(Map<String, dynamic> json) => CarRentalModel(
    name: json["name"],
    price: json["price"],
    fuel: json["fuel"],
    ac: json["ac"],
    isAuto: json["isAuto"],
    type: json["type"],
    image: json["image"],
    isAvailable: json["isAvailable"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "price": price,
    "fuel": fuel,
    "ac": ac,
    "isAuto": isAuto,
    "type": type,
    "image": image,
    "isAvailable": isAvailable,
  };
}
