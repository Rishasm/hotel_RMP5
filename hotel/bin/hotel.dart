import 'package:hotel/hotel.dart';

void main(List<String> arguments) {
  final db = HotelDatabase.inApp();
  try {
    runMenu(db);
  } finally {
    db.close();
  }
}