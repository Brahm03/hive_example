import 'package:hive/hive.dart';
import 'package:liny_app/model/car_rental_model.dart';
import 'package:path_provider/path_provider.dart';

class HiveService {
  static String boxName = "cars";
  static var carBox = Hive.box<CarRentalModel>(boxName);

  Future<void> init() async {
    final directory = await getApplicationDocumentsDirectory();
    Hive.init(directory.path);
    print(directory.path);
    Hive.registerAdapter(CarRentalModelAdapter()); // * hive modelini tanitish
    carBox = await Hive.openBox(boxName);
  }

  Future<void> writeData(CarRentalModel car) async {
    carBox = await Hive.openBox(boxName);
    carBox.add(car);
    print('MALUMOTLAR');
    print(await getCars());
  }

  Future<List<CarRentalModel>> getCars() async {
    carBox = await Hive.openBox(boxName);
    return carBox.values.toList();
  }
}
