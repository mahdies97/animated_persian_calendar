import 'package:flutter/material.dart';

import '../date_picker_controller/date_picker_class.dart';

class CustomMonthPicker extends StatefulWidget {
  final BoxConstraints constraints;
  final void Function(int) selectedMonth;
  final int initialMonth;
  final TextStyle titleStyle;
  final BoxBorder monthBoxBorder;
  final Color monthBackgroundColor;
  final TextStyle monthTextStyle;

  CustomMonthPicker({
    super.key,
    required this.constraints,
    required this.selectedMonth,
    required this.initialMonth,
    this.titleStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: Colors.grey,
    ),
    this.monthBackgroundColor = Colors.teal,
    BoxBorder? monthBoxBorder,
    this.monthTextStyle = const TextStyle(),
  }) : monthBoxBorder =
           monthBoxBorder ??
           BoxBorder.all(color: Colors.blueGrey.withValues(alpha: 0.3));

  @override
  State<CustomMonthPicker> createState() => _CustomMonthPickerState();
}

class _CustomMonthPickerState extends State<CustomMonthPicker>
    with SingleTickerProviderStateMixin {
  late int _selectedMonth;

  List months = [];
  final DatePickerController _datePickerController = DatePickerController();

  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _selectedMonth = widget.initialMonth;
    _getListOfAllMonths();
    _controller = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );

    _colorAnimation = ColorTween(
      begin: Colors.white,
      end: widget.monthBackgroundColor,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.decelerate));


    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _getListOfAllMonths() {
    setState(() {
      months = _datePickerController.monthNames;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            width: widget.constraints.maxWidth * 0.85,
            padding: EdgeInsets.fromLTRB(20, 25, 0, 15),
            child: Row(
              spacing: 5,
              children: [
                Text(
                  _datePickerController
                      .monthNameWithId(month: _selectedMonth)
                      .toString(),
                  style: widget.titleStyle,
                ),
                Icon(Icons.arrow_drop_up, size: 20),
              ],
            ),
          ),
          Container(
            height: widget.constraints.maxHeight * 0.35,
            width: widget.constraints.maxWidth * 0.85,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: widget.monthBoxBorder,
              borderRadius: BorderRadius.circular(20),
            ),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraintsScrollView) {
                return SizedBox(
                  width: double.infinity, // Ensures full width
                  child: Scrollbar(
                    thumbVisibility: true,
                    // Always show the scrollbar
                    trackVisibility: true,
                    // Optional: show the track area
                    thickness: 5,
                    // Optional: set scrollbar thickness
                    radius: Radius.circular(5),
                    interactive: true,
                    // Optional: round corners
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(0, 20, 0, 20),
                      child: months.isNotEmpty
                          ? Align(
                              alignment: Alignment.center,
                              child: Wrap(
                                textDirection: TextDirection.rtl,
                                runSpacing: 10,
                                children: List.generate(months.length, (index) {
                                  return Container(
                                    width: constraintsScrollView.maxHeight / 3,
                                    alignment: Alignment.center,
                                    child: AnimatedBuilder(
                                      animation: _colorAnimation,
                                      builder: (context, child) {
                                        return TextButton(
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStateProperty.all<Color>(
                                                  _datePickerController
                                                              .monthNameWithId(
                                                                month:
                                                                    _selectedMonth,
                                                              ) ==
                                                          months[index]
                                                      ? _colorAnimation.value!
                                                      : Colors.white,
                                                ), // Set your desired color
                                          ),
                                          onPressed: () {
                                            _controller.reset();
                                            _controller.forward();
                                            setState(() {
                                              _selectedMonth =
                                                  _datePickerController
                                                      .getMonthKey(
                                                        months[index],
                                                      )!;
                                            });
                                            widget.selectedMonth(
                                              _selectedMonth,
                                            );
                                          },
                                          child: Text(
                                            months[index].toString(),
                                            style: widget.monthTextStyle.copyWith(
                                              color:
                                                  _datePickerController
                                                          .monthNameWithId(
                                                            month:
                                                                _selectedMonth,
                                                          ) ==
                                                      months[index]
                                                  ? Colors.white
                                                  : Colors.black,
                                              fontWeight:
                                                  _datePickerController
                                                          .monthNameWithId(
                                                            month:
                                                                _selectedMonth,
                                                          ) ==
                                                      months[index]
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                }),
                              ),
                            )
                          : SizedBox.shrink(),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
