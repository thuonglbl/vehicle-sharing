// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BookingStatusAdapter extends TypeAdapter<BookingStatus> {
  @override
  final int typeId = 0;

  @override
  BookingStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BookingStatus.booked;
      case 1:
        return BookingStatus.handover;
      case 2:
        return BookingStatus.received;
      case 3:
        return BookingStatus.returned;
      case 4:
        return BookingStatus.completed;
      case 5:
        return BookingStatus.cancelled;
      default:
        return BookingStatus.booked;
    }
  }

  @override
  void write(BinaryWriter writer, BookingStatus obj) {
    switch (obj) {
      case BookingStatus.booked:
        writer.writeByte(0);
        break;
      case BookingStatus.handover:
        writer.writeByte(1);
        break;
      case BookingStatus.received:
        writer.writeByte(2);
        break;
      case BookingStatus.returned:
        writer.writeByte(3);
        break;
      case BookingStatus.completed:
        writer.writeByte(4);
        break;
      case BookingStatus.cancelled:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookingStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
