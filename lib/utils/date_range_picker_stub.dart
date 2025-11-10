import 'package:flutter/material.dart';

Future<DateTimeRange?> showDateRangePickerPlatform({
  required BuildContext context,
  DateTime? firstDate,
  DateTime? lastDate,
  DateTimeRange? initialDateRange,
}) {
  return showDateRangePicker(
    context: context,
    firstDate: firstDate ?? DateTime(2000),
    lastDate: lastDate ?? DateTime(2100),
    initialDateRange: initialDateRange,
    useRootNavigator: true,
    barrierDismissible: false,
    builder: (context, child) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 400, maxHeight: 600),
            child: child,
          ),
        ],
      );
    },
  );
}
