// Author: Dinie (2312409)
// Model class for one laundry machine (8 fields, matching the proposal).

class LaundryMachine {
  String id;
  String name;
  String mahallah;
  String type; // "Washer" or "Dryer"
  bool isFree;
  int minutesLeft;
  double price;
  bool isFavourite;

  LaundryMachine({
    required this.id,
    required this.name,
    required this.mahallah,
    required this.type,
    required this.isFree,
    required this.minutesLeft,
    required this.price,
    this.isFavourite = false,
  });
}
