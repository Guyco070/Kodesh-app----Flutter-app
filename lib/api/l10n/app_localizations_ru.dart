// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get language => 'ру́сский язы́к';

  @override
  String get main => 'главный';

  @override
  String get menu => 'Меню';

  @override
  String get settings => 'Настройки';

  @override
  String get prayersAndBlessings => 'Молитвы и благословения';

  @override
  String get aids => 'Инструменты';

  @override
  String get settingRemindersMenu => 'Настройка напоминаний';

  @override
  String get candleLightingOrderMenu => 'Порядок зажжения свечей';

  @override
  String get hanukkahCandleLightingOrderMenu => 'Зажжение свечей Хануки';

  @override
  String get sederSfiratOmer => 'Счёт Омера';

  @override
  String get tefilinOrderMenu => 'Порядок закладки филактерий';

  @override
  String get noTefilin => 'В этот день тфилин не надевают';

  @override
  String get aboutMenu => 'О приложении';

  @override
  String get choresBeforeShabbatMenu => 'Дела перед Шаббатом';

  @override
  String get havdalah => 'Авдала';

  @override
  String get ashkenazVirsion => 'Ашкеназская версия';

  @override
  String get mizrahVirsion => 'Мизрахская версия';

  @override
  String get sfaradVirsion => 'Сефардская версия';

  @override
  String get nextWeekEvants => 'События следующей недели';

  @override
  String get weekEvents => 'События недели';

  @override
  String get todayTimes => 'Сегодняшнее время';

  @override
  String get shabat => 'Шаббат';

  @override
  String get loading => 'Загрузка...';

  @override
  String get onlyShabat => 'Смотреть только Шаббат';

  @override
  String get viewAllEvents => 'Смотреть все события';

  @override
  String get viewForeignDates => 'Смотреть даты гражданского календаря';

  @override
  String get viewHebrewDates => 'Смотреть еврейские даты';

  @override
  String get noLaterTimesToShow =>
      'Более поздние времена для этой даты отсутствуют.';

  @override
  String get fromNowOn => 'Впредь';

  @override
  String get currentDate => 'Текущая дата';

  @override
  String get entryAndLightingCandles => 'Вход и зажигание свечей';

  @override
  String get departureAndHavdalah => 'Отъезд и авдала';

  @override
  String get fastBegins => 'Начало поста';

  @override
  String get fastEnds => 'Окончание поста';

  @override
  String get startDate => 'Дата начала';

  @override
  String get endDate => 'Дата окончания';

  @override
  String get eventStartDate => 'Дата начала мероприятия';

  @override
  String get eventEndDate => 'Дата окончания мероприятия';

  @override
  String get eventDay => 'День события';

  @override
  String get parasha => 'Недельная глава Торы';

  @override
  String get monday => 'Понедельник';

  @override
  String get tuesday => 'Вторник';

  @override
  String get wednesday => 'Среда';

  @override
  String get thursday => 'Четверг';

  @override
  String get friday => 'Пятница';

  @override
  String get saturday => 'Суббота';

  @override
  String get sunday => 'Воскресенье';

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String get tomorrow => 'Завтра';

  @override
  String inXDays(String days) {
    return 'Через $days дней';
  }

  @override
  String xDaysAgo(String days) {
    return '$days дней назад';
  }

  @override
  String get noIntrnetMessage =>
      'Извините, кажется, что нет подключения к Интернету. Пожалуйста, подключитесь к Интернету и нажмите кнопку обновления.';

  @override
  String get apiErrorMessage =>
      'Извините, произошла ошибка при загрузке данных. Пожалуйста, попробуйте ещё раз.';

  @override
  String get retry => 'Повторить';

  @override
  String get beforeShabatAndHolidaysSettengs => 'Перед Шаббатом и праздниками';

  @override
  String get city => 'Город';

  @override
  String get minutes => 'минуты';

  @override
  String get hours => 'часы';

  @override
  String remindMeXhoursAndYMinutesBeforeShbatAndHolidays(
    String hours,
    String minutes,
  ) {
    return 'Напомнить мне $hours часов и $minutes минут до Шаббата или праздника';
  }

  @override
  String remindMeXhoursAndYMinutesBeforeNerotHanukkah(
    String hours,
    String minutes,
  ) {
    return 'Напомни мне $hours часов и $minutes минут до зажжения свечей Хануки';
  }

  @override
  String get whatToRemindSettings =>
      'Что бы вы хотели, чтобы мы вам напомнили?';

  @override
  String get plata => 'Шаббат Блеч';

  @override
  String get plataAction => 'Подключить Шаббат Блеч';

  @override
  String get miham => 'Самовар';

  @override
  String get mihamAction => 'Подключить самовар';

  @override
  String get shabbatClock => 'Часы Шаббата';

  @override
  String get shabbatClockAction => 'Включить часы Шаббата';

  @override
  String get candleLighting => 'Зажжение свечей';

  @override
  String get hanukkahCandleLighting => 'Зажжение свечей Хануки';

  @override
  String get candleLightingAction => 'Зажечь свечи';

  @override
  String get airConditioner => 'Кондиционер';

  @override
  String get airConditionerAction => 'Включить кондиционер';

  @override
  String get phone => 'Мобильный телефон';

  @override
  String get phoneAction => 'Выключить мобильный телефон';

  @override
  String get remindCandleLightningSeperateSettings =>
      'Напомни мне зажечь свечи отдельно';

  @override
  String remindMeXhoursAndYMinutesBeforeCandlesLighning(
    String hours,
    String minutes,
  ) {
    return 'Напомни мне зажечь свечи $hours часа и $minutes минут до Шаббата или праздника';
  }

  @override
  String remindMeXhoursAndYMinutesAfterShabatForHavdalah(
    String hours,
    String minutes,
  ) {
    return 'Напомни мне совершить авдалу $hours часов и $minutes минут после Шаббата или праздника';
  }

  @override
  String get tefillin => 'Тфилин';

  @override
  String get remindTeffilinSettingsAt =>
      'Напомните мне возлагать тфилин каждый день в';

  @override
  String get roshHodesh => 'Рош Ходеш';

  @override
  String get remindRoshHodeshSettingsAt => 'Напомни мне за день до Рош Ходеш в';

  @override
  String get roshHodeshReminderWillBeAdvanced =>
      'Это напоминание будет перенесено на будние дни до двух часов дня пятницы.';

  @override
  String get sfiratOmer => 'Счёт Омера';

  @override
  String get remindSfiratOmerSettingsAt => 'Напомни мне считать Омер в';

  @override
  String get updateRemindersTitle => 'Обновить напоминания';

  @override
  String get all => 'Все';

  @override
  String get my => 'Мои';

  @override
  String get noChroesMessage =>
      'Нет задач, о которых вы просили напомнить, это можно изменить на странице настроек напоминаний.';

  @override
  String get compass => 'Компас';

  @override
  String get darkMode => 'Тёмный режим';

  @override
  String get lightMode => 'Светлый режим';

  @override
  String get systemMode => 'Системный';

  @override
  String get birkatHamazonMenu => 'Биркат Хамазон';

  @override
  String get kriyatShemaAlHamitaMenu => 'Шма перед сном';

  @override
  String get addCustomTask => 'Добавить задачу';

  @override
  String get taskName => 'Название задачи';

  @override
  String get add => 'Добавить';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get customTasksSection => 'Мои задачи';

  @override
  String get deleteTaskTitle => 'Удалить задачу?';

  @override
  String get useMyLocation => 'Использовать моё местоположение';

  @override
  String get locationNotAvailable =>
      'Не удалось определить местоположение. Проверьте разрешения.';

  @override
  String get detectingLocation => 'Определение местоположения...';

  @override
  String get dafYomiMenu => 'Daf Yomi';

  @override
  String get holidayCalendarMenu => 'Еврейский календарь праздников';

  @override
  String get todaysDaf => 'Дневной лист';

  @override
  String get noHolidaysFound => 'Праздники не найдены.';

  @override
  String get compassNotSupported =>
      'Компас не поддерживается на этом устройстве';

  @override
  String get enableCompass => 'Включить компас';

  @override
  String get search => 'Поиск...';

  @override
  String get noSearchResults => 'Результаты не найдены';

  @override
  String get zmanimDisplayModeTooltip => 'Параметры отображения';

  @override
  String get zmanimDisplayMultiExpand => 'Свёрнуто (раскрыть несколько)';

  @override
  String get zmanimDisplaySingleExpand => 'Свёрнуто (по одному)';

  @override
  String get zmanimDisplayExpandedByDefault => 'Развёрнуто';

  @override
  String get selectDateRange => 'Выбрать диапазон дат';

  @override
  String get dateRangeFrom => 'От';

  @override
  String get dateRangeTo => 'До';

  @override
  String get listView => 'Список';

  @override
  String get monthlyView => 'Месячный';

  @override
  String get torahReading => 'Чтение Торы';

  @override
  String get haftarah => 'Гафтара';

  @override
  String get mevarchimShabat => 'Шаббат Мевархим';

  @override
  String blessingMonth(String months) {
    return 'Благословение: $months';
  }

  @override
  String get molad => 'Новолуние (Молад)';

  @override
  String get sendTestNotification => 'Отправить тестовое уведомление';

  @override
  String get testNotificationTitle => 'Тестовое уведомление';

  @override
  String get testNotificationBody => 'Уведомления работают правильно!';

  @override
  String get testNotificationSent => 'Тестовое уведомление отправлено';

  @override
  String get notificationsNotAvailableOnWeb =>
      'Напоминания недоступны в браузере. Откройте приложение на телефоне, чтобы получать уведомления.';

  @override
  String get navHome => 'Главная';

  @override
  String get navTimes => 'Время';

  @override
  String get navPrayers => 'Молитвы';

  @override
  String get navReminders => 'Напоминания';

  @override
  String get mainNavigation => 'Основная навигация';

  @override
  String get candleLightingIn => 'Зажигание свечей через';

  @override
  String get shabbatEndsIn => 'Шаббат закончится через';

  @override
  String get shabbatBegins => 'Начало Шаббата';

  @override
  String get shabbatEnds => 'Окончание Шаббата';

  @override
  String get hoursColonMinutes => 'часы : минуты';

  @override
  String get shabbatShalom => 'Шабат шалом';

  @override
  String get prayerBook => 'Молитвенник';

  @override
  String get prayerVersion => 'Нусах молитвы';

  @override
  String countdownSemantics(String label, int hours, int minutes) {
    return '$label $hours ч $minutes мин';
  }

  @override
  String get previousDay => 'Предыдущий день';

  @override
  String get nextDay => 'Следующий день';

  @override
  String get chooseDate => 'Выбрать дату';

  @override
  String get chooseCity => 'Выбрать город';

  @override
  String get backToToday => 'Вернуться к сегодняшнему дню';

  @override
  String get increaseTextSize => 'Крупнее текст';

  @override
  String get decreaseTextSize => 'Мельче текст';

  @override
  String get resetTextSize => 'Обычный размер текста';

  @override
  String get splashTagline => 'SHABBAT · ZMANIM · TEFILOT';

  @override
  String get splashLoading => 'Загружаем время Шаббата';

  @override
  String get kodeshEmblemLabel => 'Логотип Kodesh';

  @override
  String get prayersSubtitle => 'Молитвенник';

  @override
  String get remindersSubtitle => 'Локальные уведомления';

  @override
  String get appearance => 'Оформление';

  @override
  String get location => 'Местоположение';

  @override
  String get display => 'Отображение';

  @override
  String get sunsetToday => 'Закат сегодня';

  @override
  String get nextRoshChodesh => 'Рош ходеш';

  @override
  String get todayWord => 'Сегодня';

  @override
  String get tomorrowWord => 'Завтра';

  @override
  String inDaysCount(int count) {
    return 'Через $count дн.';
  }

  @override
  String get openReminders => 'Открыть напоминания';

  @override
  String get remindersActive => 'Активные напоминания';

  @override
  String remindersActiveCount(int count, int total) {
    return 'Включено $count из $total';
  }

  @override
  String get omerTonight => 'Сегодня вечером считаем';

  @override
  String get omerDaysOfCounting => '49 дней счёта';

  @override
  String get omerNotNow => 'Омер считают между Песахом и Шавуотом.';

  @override
  String get direction => 'Направление';

  @override
  String get compassNorth => 'С';

  @override
  String get compassSouth => 'Ю';

  @override
  String get compassEast => 'В';

  @override
  String get compassWest => 'З';

  @override
  String get languageTitle => 'Язык';

  @override
  String get home => 'Главная';

  @override
  String reminderBeforeEntry(String time) {
    return 'За $time до начала';
  }

  @override
  String reminderAtTime(String time) {
    return 'В $time';
  }

  @override
  String get notificationSound => 'Звук уведомлений';

  @override
  String get notificationSoundSubtitle => 'Воспроизводить звук с напоминаниями';

  @override
  String get notifications => 'Уведомления';

  @override
  String get deleteTask => 'Удалить задачу';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get accessibilityMenu => 'Заявление о доступности';

  @override
  String get privacyMenu => 'Политика конфиденциальности';

  @override
  String get compassMobileOnly =>
      'Для компаса нужен телефон или планшет с датчиком направления.';

  @override
  String get openInSefaria => 'Учить на Sefaria';

  @override
  String get siteTitle => 'Kodesh – время Шабата, праздников и дня';

  @override
  String get dataSourcesTitle => 'Источники данных';

  @override
  String get dataSourcesHebcal =>
      'Время наступления и исхода субботы и праздников, зманим, еврейские даты и календарь праздников предоставлены Hebcal.com по лицензии Creative Commons Attribution 4.0 (CC BY 4.0) – creativecommons.org/licenses/by/4.0';

  @override
  String get dataSourcesOsm =>
      'Определение города по местоположению: © участники OpenStreetMap, данные доступны по лицензии Open Database License (ODbL) – openstreetmap.org/copyright';

  @override
  String get dataSourcesSefaria =>
      'Расписание Даф Йоми предоставлено Sefaria (sefaria.org)';

  @override
  String get widgetOpenAppToUpdate => 'Откройте Kodesh, чтобы обновить время';

  @override
  String siriShabbatEntry(String city, String day, String time) {
    return 'Шаббат начинается в городе $city: $day, в $time.';
  }

  @override
  String siriShabbatExit(String city, String day, String time) {
    return 'Шаббат заканчивается в городе $city: $day, в $time.';
  }

  @override
  String siriHolidayEntry(String name, String city, String day, String time) {
    return '$name: начало в городе $city: $day, в $time.';
  }

  @override
  String siriHolidayExit(String name, String city, String day, String time) {
    return '$name: окончание в городе $city: $day, в $time.';
  }

  @override
  String siriFastStart(String name, String city, String day, String time) {
    return '$name: пост начинается в городе $city: $day, в $time.';
  }

  @override
  String siriFastEnd(String name, String city, String day, String time) {
    return '$name: пост заканчивается в городе $city: $day, в $time.';
  }
}
