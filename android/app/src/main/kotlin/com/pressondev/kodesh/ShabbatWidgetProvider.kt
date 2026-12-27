package com.pressondev.kodesh

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import es.antonborri.home_widget.HomeWidgetProvider
import java.util.Date

/**
 * Home-screen widget with the next Shabbat's candle lighting and havdalah,
 * also meant for Android Auto's car widgets: no scrolling, and a compact
 * layout when the space is small.
 *
 * It shows the times the Flutter app saved for the coming weeks. The system
 * redraws it every 30 minutes (updatePeriodMillis), which moves it on to the
 * next Shabbat after havdalah.
 */
class ShabbatWidgetProvider : HomeWidgetProvider() {

  override fun onUpdate(
      context: Context,
      appWidgetManager: AppWidgetManager,
      appWidgetIds: IntArray,
      widgetData: SharedPreferences,
  ) {
    val saved = SavedShabbatot.load(widgetData)
    for (id in appWidgetIds) {
      val options = appWidgetManager.getAppWidgetOptions(id)
      appWidgetManager.updateAppWidget(id, buildViews(context, saved, isCompact(options)))
    }
  }

  override fun onAppWidgetOptionsChanged(
      context: Context,
      appWidgetManager: AppWidgetManager,
      appWidgetId: Int,
      newOptions: Bundle,
  ) {
    super.onAppWidgetOptionsChanged(context, appWidgetManager, appWidgetId, newOptions)
    val saved = SavedShabbatot.load(HomeWidgetPlugin.getData(context))
    appWidgetManager.updateAppWidget(
        appWidgetId,
        buildViews(context, saved, isCompact(newOptions)),
    )
  }

  /** Too narrow for two times side by side. A host that reports no size gets the compact one. */
  private fun isCompact(options: Bundle): Boolean =
      options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0) < WIDE_MIN_WIDTH_DP

  private fun buildViews(
      context: Context,
      saved: SavedShabbatot?,
      compact: Boolean,
  ): RemoteViews {
    val views =
        RemoteViews(
            context.packageName,
            if (compact) R.layout.shabbat_widget_compact else R.layout.shabbat_widget,
        )
    views.setOnClickPendingIntent(
        R.id.widget_root,
        HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
    )

    // Without saved text the message is in the device's language.
    if (saved != null) {
      views.setInt(
          R.id.widget_root,
          "setLayoutDirection",
          if (saved.language == "he") View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR,
      )
    }

    val shabbat = saved?.next(Date())
    if (saved == null || shabbat == null) {
      views.setTextViewText(R.id.widget_title, context.getString(R.string.shabbat_widget_name))
      views.setTextViewText(R.id.widget_city, saved?.city.orEmpty())
      views.setTextViewText(
          R.id.widget_message,
          saved?.staleText?.ifEmpty { null } ?: context.getString(R.string.shabbat_widget_empty),
      )
      views.setViewVisibility(R.id.widget_times, View.GONE)
      views.setViewVisibility(R.id.widget_message, View.VISIBLE)
      return views
    }

    views.setTextViewText(R.id.widget_title, shabbat.title)
    views.setTextViewText(R.id.widget_city, "${saved.city} · ${shabbat.date}")
    views.setTextViewText(R.id.widget_candles_label, saved.candlesLabel)
    views.setTextViewText(R.id.widget_candles_time, shabbat.candlesTime)
    views.setTextViewText(R.id.widget_havdalah_label, saved.havdalahLabel)
    views.setTextViewText(R.id.widget_havdalah_time, shabbat.havdalahTime)
    views.setViewVisibility(R.id.widget_times, View.VISIBLE)
    views.setViewVisibility(R.id.widget_message, View.GONE)
    return views
  }

  private companion object {
    const val WIDE_MIN_WIDTH_DP = 200
  }
}
