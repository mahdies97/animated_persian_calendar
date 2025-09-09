import 'package:flutter/material.dart';

import '../date_picker_controller/date_picker_class.dart';

class CustomYearPicker extends StatefulWidget {
  final BoxConstraints constraints;
  final void Function(int) selectedYear;
  final int initialYear;

  const CustomYearPicker({
    super.key,
    required this.constraints,
    required this.selectedYear,
    required this.initialYear,
  });

  @override
  State<CustomYearPicker> createState() => _CustomYearPickerState();
}

class _CustomYearPickerState extends State<CustomYearPicker> {
  late int _selectedYear;

  List _previousYears = [];
  final DatePickerController _datePickerController = DatePickerController();

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.initialYear;
    _getListOfPreviousYears();
  }

  void _getListOfPreviousYears() async {
    _previousYears = await _datePickerController.listOfYears();
    setState(() {});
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
                  _selectedYear.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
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
              border: BoxBorder.all(
                color: Colors.blueGrey.withValues(alpha: 0.15),
              ),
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
                      child: _previousYears.isNotEmpty
                          ? Align(
                              alignment: Alignment.center,
                              child: Wrap(
                                textDirection: TextDirection.rtl,
                                runSpacing: 10,
                                children: List.generate(_previousYears.length, (
                                  index,
                                ) {
                                  return Container(
                                    width: constraintsScrollView.maxHeight / 3,
                                    alignment: Alignment.center,
                                    child: TextButton(
                                      style: ButtonStyle(
                                        backgroundColor:
                                            WidgetStateProperty.all<Color>(
                                              _selectedYear ==
                                                      _previousYears[index]
                                                  ? Colors.cyan.withValues(
                                                      alpha: 0.7,
                                                    )
                                                  : Colors.white,
                                            ), // Set your desired color
                                        // Optional: shape for rounded/circular button
                                        // shape: MaterialStateProperty.all<OutlinedBorder>(
                                        //   CircleBorder(),
                                        // ),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _selectedYear = _previousYears[index];
                                        });
                                        widget.selectedYear(_selectedYear);
                                      },
                                      child: Text(
                                        _previousYears[index].toString(),
                                        style: TextStyle(
                                          color:
                                              _selectedYear ==
                                                  _previousYears[index]
                                              ? Colors.white
                                              : Colors.black,
                                          fontWeight:
                                              _selectedYear ==
                                                  _previousYears[index]
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                        ),
                                      ),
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
