// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ComparisonHistoryAdapter extends TypeAdapter<ComparisonHistory> {
  @override
  final int typeId = 0;

  @override
  ComparisonHistory read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ComparisonHistory(
      title: fields[0] as String,
      sourceText: fields[1] as String,
      targetText: fields[2] as String,
      similarity: fields[3] as double,
      dateTime: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ComparisonHistory obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.sourceText)
      ..writeByte(2)
      ..write(obj.targetText)
      ..writeByte(3)
      ..write(obj.similarity)
      ..writeByte(4)
      ..write(obj.dateTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ComparisonHistoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
