class AppPrefKeys {
  static const String user = 'user';
  static const String users = 'users';

  static String userTasks(String email) => '$email/tasks';
  static String userRemindersEnabled(String email) => '$email/reminders_enabled';
  static String userDefaultReminderHour(String email) =>
      '$email/default_reminder_hour';
  static String userDefaultReminderMinute(String email) =>
      '$email/default_reminder_minute';
}
