// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planning_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlanningModelAdapter extends TypeAdapter<PlanningModel> {
  @override
  final int typeId = 3;

  @override
  PlanningModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PlanningModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String?,
      startDate: fields[3] as DateTime,
      endDate: fields[4] as DateTime?,
      type: fields[5] as String,
      activities: (fields[6] as List?)?.cast<String>(),
      createdAt: fields[7] as DateTime,
      notes: fields[8] as String?,
      isActive: fields[9] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, PlanningModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.startDate)
      ..writeByte(4)
      ..write(obj.endDate)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.activities)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.notes)
      ..writeByte(9)
      ..write(obj.isActive);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlanningModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
