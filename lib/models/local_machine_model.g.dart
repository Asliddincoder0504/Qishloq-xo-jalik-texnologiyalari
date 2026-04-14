// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_machine_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocalMachineModelAdapter extends TypeAdapter<LocalMachineModel> {
  @override
  final int typeId = 0;

  @override
  LocalMachineModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocalMachineModel(
      machineId: fields[0] as String,
      ownerId: fields[1] as String,
      name: fields[2] as String,
      type: fields[3] as String,
      description: fields[4] as String,
      imagePaths: (fields[5] as List).cast<String>(),
      pricePerDay: fields[6] as double,
      isAvailable: fields[7] as bool,
      latitude: fields[8] as double,
      longitude: fields[9] as double,
      locationAddress: fields[10] as String,
      createdAt: fields[11] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, LocalMachineModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.machineId)
      ..writeByte(1)
      ..write(obj.ownerId)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.imagePaths)
      ..writeByte(6)
      ..write(obj.pricePerDay)
      ..writeByte(7)
      ..write(obj.isAvailable)
      ..writeByte(8)
      ..write(obj.latitude)
      ..writeByte(9)
      ..write(obj.longitude)
      ..writeByte(10)
      ..write(obj.locationAddress)
      ..writeByte(11)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalMachineModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
