import 'package:shamsi_date/shamsi_date.dart';

import '../date_picker_enums.dart';


class DatePickerController {
  final Jalali _currentDate = Jalali.now();

  final Map _weekDayNames = {
    1: "ش",
    2: "ی",
    3: "د",
    4: "س",
    5: "چ",
    6: "پ",
    7: "ج",
  };

  final List _weekNames = ['ش', 'ی', 'د', 'س', 'چ', 'پ', 'ج'];

  final Map _monthName = {
    1: "فروردین",
    2: "اردیبهشت",
    3: "خرداد",
    4: "تیر",
    5: "مرداد",
    6: "شهریور",
    7: "مهر",
    8: "آبان",
    9: "آذر",
    10: "دی",
    11: "بهمن",
    12: "اسفند",
  };

  List get weekNames => _weekNames;

  /// return all month names
  List get monthNames {
    return _monthName.values.toList();
  }

  /// generate a list of month days
  ///
  /// Note: the -1 items means we have to make a blanked sized Container to fit the month to the weekDays
  List generateMonthDays({Jalali? currentDate}) {
    currentDate ??= _currentDate;
    int starterWeekDayOfMonth = currentDate.withDay(1).weekDay;
    List<int> monthNums = List.generate(
      currentDate.monthLength + starterWeekDayOfMonth - 1,
      (index) => index < starterWeekDayOfMonth - 1
          ? -1
          : index - starterWeekDayOfMonth + 2,
    );
    return monthNums;
  }

  /// get a Jalali date (if not exist then it set the current date instead) and return the named or cumbered type of date
  ///
  /// [returnType] == named => ۱۲ شهریور ۱۴۰۴
  ///
  /// [returnType] == numbered => 1404/06/12
  String chosenDateName({
    Jalali? currentDate,
    DatePickerStringShowType? returnType = DatePickerStringShowType.named,
  }) {
    currentDate ??= _currentDate;
    if (returnType == DatePickerStringShowType.named) {
      return "${currentDate.day}  ${_monthName[currentDate.month]}  ${currentDate.year} ";
    } else {
      return "${currentDate.year}/${currentDate.month}/${currentDate.day} ";
    }
  }

  bool isSelectedDay({required int dayId, Jalali? selectedDate}) {
    selectedDate ??= _currentDate;
    if (dayId == selectedDate.day) {
      return true;
    }
    return false;
  }

  ///return the previous years for 100 years
  Future<List> listOfYears() async {
    List previousYears = [];
    int current = _currentDate.year;
    previousYears.add(current);
    for (int i = 0; i < 100; i++) {
      current -= 1;
      previousYears.add(current);
      // Decrease by 0 or 1 — e.g., alternate
    }
    return previousYears;
  }

  /// retrun the selectedDate or currentDate month name
  String monthName({Jalali? currentDate}) {
    currentDate ??= _currentDate;
    return _monthName[currentDate.month];
  }

  /// get the id of month and returns its name
  String monthNameWithId({required int month}) {
    return _monthName[month];
  }

  /// get name of month and returns its id
  int? getMonthKey(String monthName) {
    return _monthName.entries
        .firstWhere(
          (entry) => entry.value == monthName,
          orElse: () => const MapEntry(0, ''),
        )
        .key;
  }
}
