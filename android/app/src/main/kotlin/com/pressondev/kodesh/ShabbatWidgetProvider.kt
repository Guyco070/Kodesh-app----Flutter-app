package com.pressondev.kodesh

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import java.text.ParseException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Home-screen widget with the next Shabbat's candle lighting and havdalah.
 *
 * The Flutter app saves the values (see lib/helpers/shabbat_widget_data.dart,
 * whose key names are repeated here) each time it loads this week's times.
 * When the saved havdalah has passed, the widget asks the user to open the
 * app; the system redraws it every 30 minutes (updatePeriodMillis).
 */
class ShabbatWidgetProvider : HomeWidgetProvider() {

  override fun onUpdate(
      context: Context,
      appWidgetManager: AppWidgetManager,
      appWidgetIds: IntArray,
      widgetData: SharedPreferences,
  ) {
    for (id in appWidgetIds) {
      appWidgetManager.updateAppWidget(id, buildViews(context, widgetData))
    }
  }

  private fun buildViews(context: Context, data: SharedPreferences): RemoteViews {
    val views = RemoteViews(context.packageName, R.layout.shabbat_widget)
    views.setOnClickPendingIntent(
        R.id.widget_root,
        HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
    )

    val language = data.getString(KEY_LANGUAGE, null)
    val rtl = language == "he"
    views.setInt(
        R.id.widget_root,
        "setLayoutDirection",
        if (rtl) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR,
    )

    val havdalahAt = parseWallClock(data.getString(KEY_HAVDALAH_AT, null))
    val hasData = havdalahAt != null
    val isOver = havdalahAt != null && havdalahAt.before(Date())

    views.setTextViewText(
        R.id.widget_title,
        data.getString(KEY_TITLE, null) ?: context.getString(R.string.shabbat_widget_name),
    )
    views.setTextViewText(R.id.widget_city, data.getString(KEY_CITY, ""))
    views.setTextViewText(R.id.widget_candles_label, data.getString(KEY_CANDLES_LABEL, ""))
    views.setTextViewText(R.id.widget_candles_time, data.getString(KEY_CANDLES_TIME, ""))
    views.setTextViewText(R.id.widget_havdalah_label, data.getString(KEY_HAVDALAH_LABEL, ""))
    views.setTextViewText(R.id.widget_havdalah_time, data.getString(KEY_HAVDALAH_TIME, ""))

    if (hasData && !isOver) {
      views.setViewVisibility(R.id.widget_times, View.VISIBLE)
      views.setViewVisibility(R.id.widget_message, View.GONE)
    } else {
      views.setViewVisibility(R.id.widget_times, View.GONE)
      views.setViewVisibility(R.id.widget_message, View.VISIBLE)
      views.setTextViewText(
          R.id.widget_message,
          if (isOver) data.getString(KEY_STALE_TEXT, null) ?: context.getString(R.string.shabbat_widget_empty)
          else context.getString(R.string.shabbat_widget_empty),
      )
    }
    return views
  }

  /** Reads "2026-12-25T16:12:00" as a time in the device's time zone. */
  private fun parseWallClock(value: String?): Date? {
    if (value == null) return null
    return try {
      SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US).parse(value)
    } catch (e: ParseException) {
      null
    }
  }

  private companion object {
    // Must match ShabbatWidgetKeys in lib/helpers/shabbat_widget_data.dart.
    const val KEY_TITLE = "shabbat_title"
    const val KEY_CITY = "shabbat_city"
    const val KEY_CANDLES_LABEL = "shabbat_candles_label"
    const val KEY_HAVDALAH_LABEL = "shabbat_havdalah_label"
    const val KEY_CANDLES_TIME = "shabbat_candles_time"
    const val KEY_HAVDALAH_TIME = "shabbat_havdalah_time"
    const val KEY_HAVDALAH_AT = "shabbat_havdalah_at"
    const val KEY_STALE_TEXT = "shabbat_stale_text"
    const val KEY_LANGUAGE = "shabbat_language"
  }
}
