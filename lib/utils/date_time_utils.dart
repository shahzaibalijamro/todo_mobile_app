import 'package:intl/intl.dart';
import 'package:ticked/models/task_model.dart';

String formatDateTimeIntoTime(DateTime dateTime) {
  return DateFormat('h:mm a').format(dateTime);
}

String getCurrentDay() {
  final DateTime rightNow = DateTime.now();
  return DateFormat('EEEE, MMMM d').format(rightNow);
}

String formatDateForDatePicker(DateTime dateTime) {
  final DateTime rightNow = DateTime.now();
  if (dateTime.day == rightNow.day) {
    return "Today";
  }
  if (dateTime.day == rightNow.day + 1) {
    return "Tomorrow";
  }
  return DateFormat("dd/MM/yyyy").format(dateTime);
}

String isMorningOrAfterNoon() {
  final DateTime rightNow = DateTime.now();
  final period = DateFormat('a').format(rightNow);
  return period == "AM" ? "Morning" : "Evening";
}
