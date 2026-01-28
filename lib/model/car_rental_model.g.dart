// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_rental_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CarRentalModelAdapter extends TypeAdapter<CarRentalModel> {
  @override
  final int typeId = 0;

  @override
  CarRentalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CarRentalModel(
      name: fields[1] as String,
      price: fields[2] as int,
      fuel: fields[3] as int,
      ac: fields[4] as bool,
      isAuto: fields[5] as bool,
      type: fields[6] as String,
      image: fields[7] as String,
      isAvailable: fields[8] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, CarRentalModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.fuel)
      ..writeByte(4)
      ..write(obj.ac)
      ..writeByte(5)
      ..write(obj.isAuto)
      ..writeByte(6)
      ..write(obj.type)
      ..writeByte(7)
      ..write(obj.image)
      ..writeByte(8)
      ..write(obj.isAvailable);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarRentalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
