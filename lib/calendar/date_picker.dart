import 'package:animated_persian_calendar/calendar/screens/month_picker.dart';
import 'package:animated_persian_calendar/calendar/screens/year_picker.dart';
import 'package:flutter/material.dart';
import 'package:shamsi_date/shamsi_date.dart';

import 'button/button.dart';
import 'date_picker_controller/date_picker_class.dart';
import 'date_picker_enums.dart';

class CustomDatePicker extends StatefulWidget {
  final VoidCallback? onChange;

  //
  /// text title style
  final TextStyle titleStyle;

  /// year picker text style
  final TextStyle yearTitleStyle;

  /// month picker text style
  final TextStyle monthTitleStyle;

  /// week day name style
  final TextStyle weekDayNameTextStyle;

  ///background color of calendar
  final Color calendarBackgroundColor;

  ///background color of calendar
  final Color? switchButtonHoverColor;

  ///background color of calendar
  final Color? switchButtonHighlightColor;

  ///background color of calendar
  final Color? switchButtonSplashColor;

  ///
  final Color selectedDayBoxColor;

  ///
  final Color dayBoxColor;

  ///
  final TextStyle dayTextStyle;

  ///
  final Color selectedDayTextColor;

  ///
  final Color dayTextColor;

  ///
  final Color confirmButtonColor;

  ///
  final Color cancelButtonColor;

  ///
  final TextStyle confirmButtonStyle;

  ///
  final TextStyle cancelButtonStyle;

  ///
  final double? buttonBorderRadius;

  /// selected date
  final void Function(String, Jalali)? onBirthdaySet;

  CustomDatePicker({
    super.key,
    required this.onChange,
    this.onBirthdaySet,
    this.calendarBackgroundColor = Colors.white,
    this.monthTitleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: Colors.grey,
    ),
    this.titleStyle = const TextStyle(fontSize: 20),
    this.weekDayNameTextStyle = const TextStyle(fontWeight: FontWeight.w700),
    this.yearTitleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: Colors.blueGrey,
    ),
    this.switchButtonHighlightColor,
    this.switchButtonHoverColor,
    this.switchButtonSplashColor,
    this.selectedDayBoxColor = Colors.teal,
    this.dayBoxColor = Colors.white,
    this.dayTextStyle = const TextStyle(fontSize: 16),
    this.dayTextColor = Colors.white,
    this.selectedDayTextColor = Colors.grey,
    this.confirmButtonColor = Colors.indigo,
    this.cancelButtonColor = Colors.indigo,
    this.cancelButtonStyle = const TextStyle(
      color: Colors.indigo,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    this.confirmButtonStyle = const TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    this.buttonBorderRadius,
  }) {
    assert(
      dayTextStyle.color == null,
      'dayTextStyle should not have a color! set color for it with selectedDayTextColor property.',
    );
  }

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  final DatePickerController _datePickerController = DatePickerController();
  List monthDayNums = [];
  Jalali selectedDate = Jalali.now();
  DatePickerType _datePickerType = DatePickerType.none;

  @override
  void initState() {
    super.initState();
    _initMonthNums();
  }

  void _initMonthNums() {
    if (!mounted) return;
    setState(() {
      monthDayNums = _datePickerController.generateMonthDays(
        currentDate: selectedDate,
      );
    });
  }

  /// switch between year, month or day picker
  Widget _selectedDatePicketTypeWidget(BoxConstraints constraints) {
    switch (_datePickerType) {
      case DatePickerType.none:
        return Container(
          color: widget.calendarBackgroundColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 10,
            children: [
              Container(
                width: constraints.maxWidth,
                alignment: Alignment.center,
                padding: EdgeInsets.only(top: 25),
                child: Text(
                  textDirection: TextDirection.rtl,
                  _datePickerController.chosenDateName(
                    currentDate: selectedDate,
                  ),
                  style: widget.titleStyle,
                ),
              ),
              SizedBox(
                width: constraints.maxWidth * 0.95,
                child: Divider(color: Colors.grey.withAlpha(100)),
              ),
              Container(
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  spacing: 5,
                  children: [
                    Align(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _datePickerType = DatePickerType.yearPicker;
                          });
                        },
                        child: Row(
                          children: [
                            Text(
                              selectedDate.year.toString(),
                              style: widget.yearTitleStyle,
                            ),
                            Icon(Icons.arrow_drop_down_sharp, size: 20),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _datePickerType = DatePickerType.monthPicker;
                          });
                        },
                        child: Row(
                          children: [
                            Text(
                              _datePickerController.monthName(
                                currentDate: selectedDate,
                              ),
                              style: widget.monthTitleStyle,
                            ),
                            Icon(Icons.arrow_drop_down_sharp, size: 20),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                            // color: ,
                            hoverColor: widget.switchButtonHoverColor,
                            highlightColor: widget.switchButtonHighlightColor,
                            splashColor: widget.switchButtonSplashColor,
                            onPressed: () {
                              setState(() {
                                selectedDate = selectedDate.addMonths(1);
                              });
                              _initMonthNums();
                            },
                            icon: Icon(Icons.navigate_before_rounded),
                          ),
                          IconButton(
                            hoverColor: widget.switchButtonHoverColor,
                            highlightColor: widget.switchButtonHighlightColor,
                            splashColor: widget.switchButtonSplashColor,
                            onPressed: () {
                              setState(() {
                                selectedDate = selectedDate.addMonths(-1);
                              });
                              _initMonthNums();
                            },
                            icon: Icon(Icons.navigate_next_rounded),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: SingleChildScrollView(
                  primary: false,
                  child: Wrap(
                    textDirection: TextDirection.rtl,
                    spacing: 0,
                    direction: Axis.horizontal,
                    runSpacing: 8,
                    children: List.generate(
                      _datePickerController.weekNames.length,
                      (index) {
                        return Container(
                          width:
                              (constraints.maxWidth /
                              _datePickerController.weekNames.length),
                          alignment: Alignment.center,
                          child: Text(
                            _datePickerController.weekNames[index],
                            style: widget.weekDayNameTextStyle,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Wrap(
                  textDirection: TextDirection.rtl,
                  spacing: 0,
                  direction: Axis.horizontal,
                  runSpacing: 8,
                  children: monthDayNums.isNotEmpty
                      ? List.generate(monthDayNums.length, (index) {
                          if (monthDayNums[index] == -1) {
                            return Container(
                              width:
                                  (constraints.maxWidth /
                                  _datePickerController.weekNames.length),
                              alignment: Alignment.center,
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(shape: BoxShape.circle),
                            );
                          } else {
                            return Container(
                              width:
                                  (constraints.maxWidth /
                                  _datePickerController.weekNames.length),
                              alignment: Alignment.center,
                              child: TextButton(
                                style: ButtonStyle(
                                  backgroundColor:
                                      WidgetStateProperty.all<Color>(
                                        _datePickerController.isSelectedDay(
                                              dayId: monthDayNums[index],
                                              selectedDate: selectedDate,
                                            )
                                            ? widget.selectedDayBoxColor
                                            : widget.dayBoxColor,
                                      ),
                                  shape:
                                      WidgetStateProperty.all<OutlinedBorder>(
                                        const CircleBorder(),
                                      ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedDate = selectedDate.withDay(
                                      monthDayNums[index],
                                    );
                                  });
                                },
                                child: SizedBox(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      monthDayNums[index].toString(),
                                      style: widget.dayTextStyle.copyWith(
                                        color:
                                            _datePickerController.isSelectedDay(
                                              dayId: monthDayNums[index],
                                              selectedDate: selectedDate,
                                            )
                                            ? widget.dayTextColor
                                            : widget.selectedDayTextColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }
                        })
                      : [SizedBox.shrink()],
                ),
              ),
            ],
          ),
        );
      case DatePickerType.yearPicker:
        return CustomYearPicker(
          constraints: constraints,
          initialYear: selectedDate.year,
          selectedYear: (int year) {
            setState(() {
              selectedDate = selectedDate.withYear(year);
            });
            _initMonthNums();
          },
        );
      case DatePickerType.monthPicker:
        return CustomMonthPicker(
          constraints: constraints,
          selectedMonth: (int month) {
            setState(() {
              selectedDate = selectedDate.withMonth(month);
            });
          },
          initialMonth: selectedDate.month,
        );
      default:
        return Text("error");
    }
  }

  void _cancelAction() {
    if (_datePickerType == DatePickerType.none) {
      Navigator.pop(context);
    } else {
      setState(() {
        _datePickerType = DatePickerType.none;
      });
    }
  }

  void _confirmAction() {
    if (_datePickerType == DatePickerType.none) {
      if (widget.onBirthdaySet != null) {
        widget.onBirthdaySet!(
          _datePickerController.chosenDateName(
            currentDate: selectedDate,
            returnType: DatePickerStringShowType.numbered,
          ),
          selectedDate,
        );
      }
      Navigator.pop(context);
    } else {
      setState(() {
        _datePickerType = DatePickerType.none;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            Flexible(
              fit: FlexFit.loose,
              child: SingleChildScrollView(
                primary: false,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  reverseDuration: const Duration(milliseconds: 200),
                  switchInCurve: Curves.decelerate,
                  switchOutCurve: Curves.decelerate,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        final slideAnimation = Tween<Offset>(
                          begin: const Offset(
                            2.0,
                            0.0,
                          ), // slide from right to left
                          end: Offset.zero,
                        ).animate(animation);
                        return SlideTransition(
                          position: slideAnimation,
                          textDirection: TextDirection.rtl,
                          child: child,
                        );
                      },
                  child: _selectedDatePicketTypeWidget(constraints),
                ),
              ),
            ),
            ButtonWidget(
              title: "تایید",
              textStyle: widget.confirmButtonStyle,
              borderRadius: widget.buttonBorderRadius,
              isGradient: false,
              backgroundColor: widget.confirmButtonColor,
              constraints: constraints,
              onPressed: () {
                _confirmAction();
              },
              width: 0.85,
              height: 45,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 25.0),
              child: ButtonWidget(
                title: "انصراف",
                textStyle: widget.cancelButtonStyle,
                isGradient: true,
                borderRadius: widget.buttonBorderRadius,
                setDefaultGradient: false,
                borderColor: widget.cancelButtonColor,
                constraints: constraints,
                width: 0.85,
                height: 45,
                onPressed: () {
                  _cancelAction();
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
