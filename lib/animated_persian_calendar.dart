import 'package:animated_bottom_sheet/animated_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:shamsi_date/shamsi_date.dart';

import 'calendar/date_picker.dart';

/// A Calculator.
class AnimatedPersianCalendar {
  static open(BuildContext context) {
    AnimatedBottomSheet.open(
      context: context,
      duration: const Duration(milliseconds: 300),
      curve: Curves.decelerate,
      bottomSheetContentBuilder: (StateSetter setModalState) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
          child: CustomDatePicker(
            onChange: () {
              setModalState(() {});
            },
            onBirthdaySet: (String birthdayShow, Jalali birthDate) {

            },
          ),
        );
      },
    );
  }
}
