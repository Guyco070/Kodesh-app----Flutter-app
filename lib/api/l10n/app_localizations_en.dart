// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'English';

  @override
  String get main => 'Main';

  @override
  String get menu => 'Menu';

  @override
  String get settings => 'Settings';

  @override
  String get prayersAndBlessings => 'Prayers and Blessings';

  @override
  String get aids => 'Aids';

  @override
  String get settingRemindersMenu => 'Setting reminders';

  @override
  String get candleLightingOrderMenu => 'Shabat candle lighting order';

  @override
  String get hanukkahCandleLightingOrderMenu => 'Hanukkah candle lighting';

  @override
  String get sederSfiratOmer => 'Counting of the Omer';

  @override
  String get tefilinOrderMenu => 'Laying of phylacteries';

  @override
  String get noTefilin => 'Do not put on tefillin on this day';

  @override
  String get aboutMenu => 'About';

  @override
  String get choresBeforeShabbatMenu => 'Chores before Shabbat';

  @override
  String get havdalah => 'Havdalah';

  @override
  String get ashkenazVirsion => 'Ashkenaz Version';

  @override
  String get mizrahVirsion => 'Mizrah Version';

  @override
  String get sfaradVirsion => 'Sfarad Version';

  @override
  String get nextWeekEvants => 'Next Week Evants';

  @override
  String get weekEvents => 'Week\'s events';

  @override
  String get todayTimes => 'Today\'s times';

  @override
  String get shabat => 'Shabat';

  @override
  String get loading => 'Loading...';

  @override
  String get onlyShabat => 'View only shabat';

  @override
  String get viewAllEvents => 'View all events';

  @override
  String get viewForeignDates => 'View foreign dates';

  @override
  String get viewHebrewDates => 'View Hebrew dates';

  @override
  String get noLaterTimesToShow =>
      'There are no later times to show for this date.';

  @override
  String get fromNowOn => 'From now on';

  @override
  String get currentDate => 'Current date';

  @override
  String get entryAndLightingCandles => 'Entry and lighting candles';

  @override
  String get departureAndHavdalah => 'Departure and havdalah';

  @override
  String get fastBegins => 'Fast begins';

  @override
  String get fastEnds => 'Fast ends';

  @override
  String get startDate => 'Start date';

  @override
  String get endDate => 'End date';

  @override
  String get eventStartDate => 'Event start date';

  @override
  String get eventEndDate => 'Event end date';

  @override
  String get eventDay => 'Event day';

  @override
  String get parasha => 'Weekly Torah Portion';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String inXDays(String days) {
    return 'In $days days';
  }

  @override
  String xDaysAgo(String days) {
    return '$days days ago';
  }

  @override
  String get noIntrnetMessage =>
      'Sorry, it appears that there is no internet connection, please connect to the internet and press the refresh button.';

  @override
  String get apiErrorMessage =>
      'Sorry, something went wrong while loading data. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get beforeShabatAndHolidaysSettengs => 'Before shabat and holidays';

  @override
  String get city => 'City';

  @override
  String get minutes => 'minutes';

  @override
  String get hours => 'hours';

  @override
  String remindMeXhoursAndYMinutesBeforeShbatAndHolidays(
    String hours,
    String minutes,
  ) {
    return 'Remind me $hours hours and $minutes minutes before shabat or holiday';
  }

  @override
  String remindMeXhoursAndYMinutesBeforeNerotHanukkah(
    String hours,
    String minutes,
  ) {
    return 'Remind me $hours hours and $minutes minutes before lighting Hanukkah candles';
  }

  @override
  String get whatToRemindSettings => 'What would you like us to remind you ?';

  @override
  String get plata => 'Shabbat blech';

  @override
  String get plataAction => 'Connect Shabbat blech';

  @override
  String get miham => 'Samovar';

  @override
  String get mihamAction => 'Connect samovar';

  @override
  String get shabbatClock => 'Shabbat clock';

  @override
  String get shabbatClockAction => 'Turn on Shabbat clock';

  @override
  String get candleLighting => 'Candle lighting';

  @override
  String get hanukkahCandleLighting => 'Hanukkah candle lighting';

  @override
  String get candleLightingAction => 'light candles';

  @override
  String get airConditioner => 'Air conditioner';

  @override
  String get airConditionerAction => 'Turn on the air conditioner';

  @override
  String get phone => 'cell phone';

  @override
  String get phoneAction => 'Turn off the cell phone';

  @override
  String get remindCandleLightningSeperateSettings =>
      'Remind me to light candles separately';

  @override
  String remindMeXhoursAndYMinutesBeforeCandlesLighning(
    String hours,
    String minutes,
  ) {
    return 'Remind me to light candles $hours hours and $minutes minutes before shabat or holiday';
  }

  @override
  String remindMeXhoursAndYMinutesAfterShabatForHavdalah(
    String hours,
    String minutes,
  ) {
    return 'Remind me to light candles $hours hours and $minutes minutes after shabat or holiday for Havdalh';
  }

  @override
  String get tefillin => 'Tefillin';

  @override
  String get remindTeffilinSettingsAt =>
      'Remind me to ley on tefillin every day at';

  @override
  String get roshHodesh => 'Rosh Hodesh';

  @override
  String get remindRoshHodeshSettingsAt =>
      'Remind me the day before Rosh Chodesh at';

  @override
  String get roshHodeshReminderWillBeAdvanced =>
      'This reminder will be advanced to weekdays until two o\'clock in the afternoon.';

  @override
  String get sfiratOmer => 'Counting of the Omer';

  @override
  String get remindSfiratOmerSettingsAt => 'Remind counting of the Omer at';

  @override
  String get updateRemindersTitle => 'Update reminders';

  @override
  String get all => 'All';

  @override
  String get my => 'My';

  @override
  String get noChroesMessage =>
      'There are no tasks that you asked us to remind you of, this can be changed on the setting reminders page.';

  @override
  String get compass => 'Compass';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get lightMode => 'Light mode';

  @override
  String get systemMode => 'System';

  @override
  String get birkatHamazonMenu => 'Birkat Hamazon';

  @override
  String get kriyatShemaAlHamitaMenu => 'Bedtime Shema';

  @override
  String get addCustomTask => 'Add task';

  @override
  String get taskName => 'Task name';

  @override
  String get add => 'Add';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get customTasksSection => 'My custom tasks';

  @override
  String get deleteTaskTitle => 'Delete task?';

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get locationNotAvailable =>
      'Could not detect location. Please check location permissions.';

  @override
  String get detectingLocation => 'Detecting location...';

  @override
  String get dafYomiMenu => 'Daf Yomi';

  @override
  String get holidayCalendarMenu => 'Jewish Holiday Calendar';

  @override
  String get todaysDaf => 'Today\'s Daf';

  @override
  String get noHolidaysFound => 'No holidays found.';

  @override
  String get compassNotSupported => 'Compass is not supported on this device';

  @override
  String get enableCompass => 'Enable Compass';

  @override
  String get search => 'Search...';

  @override
  String get noSearchResults => 'No results found';

  @override
  String get zmanimDisplayModeTooltip => 'Display options';

  @override
  String get zmanimDisplayMultiExpand => 'Collapsed (expand several)';

  @override
  String get zmanimDisplaySingleExpand => 'Collapsed (one at a time)';

  @override
  String get zmanimDisplayExpandedByDefault => 'Expanded';

  @override
  String get selectDateRange => 'Select date range';

  @override
  String get dateRangeFrom => 'From';

  @override
  String get dateRangeTo => 'To';

  @override
  String get listView => 'List';

  @override
  String get monthlyView => 'Monthly';

  @override
  String get torahReading => 'Torah Reading';

  @override
  String get haftarah => 'Haftarah';

  @override
  String get mevarchimShabat => 'Shabbat Mevarchim';

  @override
  String blessingMonth(String months) {
    return 'Blessing: $months';
  }

  @override
  String get molad => 'New Moon (Molad)';

  @override
  String get sendTestNotification => 'Send test notification';

  @override
  String get testNotificationTitle => 'Test notification';

  @override
  String get testNotificationBody => 'Notifications are working correctly!';

  @override
  String get testNotificationSent => 'Test notification sent';

  @override
  String get notificationsNotAvailableOnWeb =>
      'Reminders aren\'t available in the browser. Open the app on your phone to receive notifications.';

  @override
  String get navHome => 'Home';

  @override
  String get navTimes => 'Times';

  @override
  String get navPrayers => 'Prayers';

  @override
  String get navReminders => 'Reminders';

  @override
  String get mainNavigation => 'Main navigation';

  @override
  String get candleLightingIn => 'Candle lighting in';

  @override
  String get shabbatEndsIn => 'Shabbat ends in';

  @override
  String get shabbatBegins => 'Shabbat begins';

  @override
  String get shabbatEnds => 'Shabbat ends';

  @override
  String get hoursColonMinutes => 'hours : minutes';

  @override
  String get shabbatShalom => 'Shabbat Shalom';

  @override
  String get prayerBook => 'Prayer book';

  @override
  String get prayerVersion => 'Prayer version';

  @override
  String countdownSemantics(String label, int hours, int minutes) {
    return '$label $hours hours and $minutes minutes';
  }

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get chooseDate => 'Choose date';

  @override
  String get chooseCity => 'Choose city';

  @override
  String get backToToday => 'Back to today';

  @override
  String get increaseTextSize => 'Larger text';

  @override
  String get decreaseTextSize => 'Smaller text';

  @override
  String get resetTextSize => 'Default text size';

  @override
  String get splashTagline => 'SHABBAT · ZMANIM · TEFILOT';

  @override
  String get splashLoading => 'Loading Shabbat times';

  @override
  String get kodeshEmblemLabel => 'Kodesh logo';

  @override
  String get prayersSubtitle => 'Prayer book';

  @override
  String get remindersSubtitle => 'Local notifications';

  @override
  String get appearance => 'Appearance';

  @override
  String get location => 'Location';

  @override
  String get display => 'Display';

  @override
  String get sunsetToday => 'Sunset today';

  @override
  String get nextRoshChodesh => 'Rosh Chodesh';

  @override
  String get todayWord => 'Today';

  @override
  String get tomorrowWord => 'Tomorrow';

  @override
  String inDaysCount(int count) {
    return 'In $count days';
  }

  @override
  String get openReminders => 'Open reminders';

  @override
  String get remindersActive => 'Active reminders';

  @override
  String remindersActiveCount(int count, int total) {
    return '$count of $total on';
  }

  @override
  String get omerTonight => 'Tonight we count';

  @override
  String get omerDaysOfCounting => '49 days of counting';

  @override
  String get omerNotNow => 'The Omer is counted between Passover and Shavuot.';

  @override
  String get direction => 'Direction';

  @override
  String get compassNorth => 'N';

  @override
  String get compassSouth => 'S';

  @override
  String get compassEast => 'E';

  @override
  String get compassWest => 'W';

  @override
  String get languageTitle => 'Language';

  @override
  String get home => 'Home';

  @override
  String reminderBeforeEntry(String time) {
    return '$time before it begins';
  }

  @override
  String reminderAtTime(String time) {
    return 'At $time';
  }

  @override
  String get notificationSound => 'Notification sound';

  @override
  String get notificationSoundSubtitle => 'Play a sound with reminders';

  @override
  String get notifications => 'Notifications';

  @override
  String get deleteTask => 'Delete task';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get accessibilityMenu => 'Accessibility statement';

  @override
  String get privacyMenu => 'Privacy policy';

  @override
  String get compassMobileOnly =>
      'The compass needs a phone or tablet with a direction sensor.';

  @override
  String get openInSefaria => 'Learn on Sefaria';

  @override
  String get siteTitle => 'Kodesh – Shabbat, holiday and daily times';

  @override
  String get dataSourcesTitle => 'Data sources';

  @override
  String get dataSourcesHebcal =>
      'Shabbat and holiday times, zmanim, Hebrew dates and the holiday calendar are provided by Hebcal.com, licensed under Creative Commons Attribution 4.0 (CC BY 4.0) – creativecommons.org/licenses/by/4.0';

  @override
  String get dataSourcesOsm =>
      'City detection by location: © OpenStreetMap contributors, data available under the Open Database License (ODbL) – openstreetmap.org/copyright';

  @override
  String get dataSourcesSefaria =>
      'Daf Yomi schedule provided by Sefaria (sefaria.org)';

  @override
  String get widgetOpenAppToUpdate => 'Open Kodesh to update the times';

  @override
  String siriShabbatEntry(String city, String day, String time) {
    return 'Shabbat begins in $city on $day at $time.';
  }

  @override
  String siriShabbatExit(String city, String day, String time) {
    return 'Shabbat ends in $city on $day at $time.';
  }

  @override
  String siriHolidayEntry(String name, String city, String day, String time) {
    return '$name begins in $city on $day at $time.';
  }

  @override
  String siriHolidayExit(String name, String city, String day, String time) {
    return '$name ends in $city on $day at $time.';
  }

  @override
  String siriFastStart(String name, String city, String day, String time) {
    return '$name: the fast begins in $city on $day at $time.';
  }

  @override
  String siriFastEnd(String name, String city, String day, String time) {
    return '$name: the fast ends in $city on $day at $time.';
  }
}
