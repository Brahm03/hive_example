// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:liny_app/model/car_rental_model.dart';

class TaskModel {
  String name;
  String description;
  String image;
  String prority;

  TaskModel({
    required this.name,
    required this.description,
    required this.image,
    this.prority = "low",
  });
}

List<TaskModel> tasklar = [
  TaskModel(
    name: 'Meeting up with friends',
    description: 'hang out',
    image:
        'https://images.unsplash.com/photo-1631729779674-1f369e1116b4?q=80&w=2612&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    prority: 'high',
  ),
  TaskModel(
    name: 'Finishing the home work',
    description: 'Flutter project',
    image:
        'https://images.unsplash.com/photo-1605379399642-870262d3d051?q=80&w=2706&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    prority: 'high',
  ),
  TaskModel(
    name: 'Hiking',
    description: 'Mountain',
    image:
        'https://images.unsplash.com/photo-1533240332313-0db49b459ad6?q=80&w=1287&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    prority: 'high',
  ),
];

class ProductModel {
  String name;
  String image;
  double price;
  double oldPrice;
  double rating;
  bool onDiscount;
  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.onDiscount,
  });
}

List<ProductModel> maxsulotlar = [
  ProductModel(
    name: 'Sumka',
    image: 'https:///unsplash.com',
    price: 250.000,
    oldPrice: 400.000,
    rating: 4.7,
    onDiscount: false,
  ),
  ProductModel(
    name: 'Sumka',
    image: 'https:///unsplash.com',
    price: 250.000,
    oldPrice: 400.000,
    rating: 4.7,
    onDiscount: false,
  ),
  ProductModel(
    name: 'Sumka',
    image: 'https:///unsplash.com',
    price: 250.000,
    oldPrice: 400.000,
    rating: 4.7,
    onDiscount: false,
  ),
];
// SUV Cars List
List<CarRentalModel> suvCars = [
  CarRentalModel(
    name: 'Toyota RAV4',
    price: 42,
    fuel: 95,
    ac: true,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/rav4.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Tesla Model Y',
    price: 68,
    fuel: 0, // Electric
    ac: false,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/model_y.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'BMW X5',
    price: 85,
    fuel: 95,
    ac: true,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/x5.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Honda CR-V',
    price: 38,
    fuel: 92,
    ac: false,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/crv.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Range Rover Sport',
    price: 110,
    fuel: 98,
    ac: true,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/range_rover.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Kia Sorento',
    price: 32,
    fuel: 92,
    ac: false,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/sorento.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Porsche Cayenne',
    price: 125,
    fuel: 98,
    ac: true,
    isAuto: true,
    type: 'SUV',
    image: 'assets/images/cayenne.jpg',
    isAvailable: true,
  ),
];

// Sedan Cars List
List<CarRentalModel> sedanCars = [
  CarRentalModel(
    name: 'Toyota Camry',
    price: 28,
    fuel: 92,
    ac: false,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/camry.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'BMW 5 Series',
    price: 65,
    fuel: 95,
    ac: true,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/bmw5.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Tesla Model 3',
    price: 45,
    fuel: 0, // Electric
    ac: false,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/model3.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Hyundai Sonata',
    price: 26,
    fuel: 92,
    ac: false,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/sonata.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Audi A6',
    price: 72,
    fuel: 95,
    ac: true,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/a6.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Chevrolet Malibu',
    price: 24,
    fuel: 92,
    ac: false,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/malibu.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Lexus ES',
    price: 55,
    fuel: 95,
    ac: true,
    isAuto: true,
    type: 'Sedan',
    image: 'assets/images/lexus_es.jpg',
    isAvailable: true,
  ),
];

// All cars combined
List<CarRentalModel> allCars = [...suvCars, ...sedanCars];

// Optional: You can also create more categories
List<CarRentalModel> luxuryCars = [
  CarRentalModel(
    name: 'Mercedes S-Class',
    price: 150,
    fuel: 98,
    ac: true,
    isAuto: true,
    type: 'Luxury',
    image: 'assets/images/s_class.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Rolls Royce Ghost',
    price: 450,
    fuel: 98,
    ac: true,
    isAuto: true,
    type: 'Luxury',
    image: 'assets/images/ghost.jpg',
    isAvailable: true,
  ),
];

List<CarRentalModel> economyCars = [
  CarRentalModel(
    name: 'Toyota Corolla',
    price: 22,
    fuel: 92,
    ac: false,
    isAuto: false,
    type: 'Economy',
    image: 'assets/images/corolla.jpg',
    isAvailable: true,
  ),
  CarRentalModel(
    name: 'Honda Civic',
    price: 25,
    fuel: 92,
    ac: false,
    isAuto: true,
    type: 'Economy',
    image: 'assets/images/civic.jpg',
    isAvailable: true,
  ),
];
