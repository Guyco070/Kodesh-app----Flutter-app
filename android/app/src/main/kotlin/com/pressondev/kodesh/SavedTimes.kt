package com.pressondev.kodesh

import android.content.SharedPreferences
import java.text.ParseException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import org.json.JSONException
import org.json.JSONObject

/** A Shabbat, a holiday or a fast as the Flutter app saved it. */
data class SavedItem(
    val title: String,
    val date: String,
    val startLabel: String,
    val startTime: String,
    val endLabel: String,
    val endTime: String,
    val showUntil: Date,
)

/** One night's Chanukah candle lighting, shown on that day only. */
data class SavedChanukah(
    val title: String,
    val time: String,
    val showFrom: Date,
    val showUntil: Date,
)

/**
 * The coming times the Flutter app saved last. The names match HomeWidgetKeys
 * in lib/helpers/home_widget_data.dart.
 */
data class SavedTimes(
    val city: String,
    val language: String,
    val staleText: String,
    val items: List<SavedItem>,
    val chanukah: List<SavedChanukah>,
) {
  /** The item to show at [now]: the current one until it is over, then the next. */
  fun next(now: Date): SavedItem? = items.firstOrNull { it.showUntil.after(now) }

  /** The Chanukah candles of the day of [now], if there are any. */
  fun chanukah(now: Date): SavedChanukah? =
      chanukah.firstOrNull { !it.showFrom.after(now) && it.showUntil.after(now) }

  companion object {
    private const val STORAGE_KEY = "kodesh_times"

    /** Null before the app has loaded any times. */
    fun load(data: SharedPreferences): SavedTimes? {
      val raw = data.getString(STORAGE_KEY, null) ?: return null
      return try {
        val json = JSONObject(raw)
        val list = json.getJSONArray("items")
        val nights = json.getJSONArray("chanukah")
        SavedTimes(
            city = json.optString("city"),
            language = json.optString("language"),
            staleText = json.optString("staleText"),
            items = (0 until list.length()).mapNotNull { parse(list.getJSONObject(it)) },
            chanukah =
                (0 until nights.length()).mapNotNull { parseChanukah(nights.getJSONObject(it)) },
        )
      } catch (e: JSONException) {
        null
      }
    }

    private fun parse(json: JSONObject): SavedItem? {
      val showUntil = parseWallClock(json.optString("showUntil")) ?: return null
      return SavedItem(
          title = json.optString("title"),
          date = json.optString("date"),
          startLabel = json.optString("startLabel"),
          startTime = json.optString("startTime"),
          endLabel = json.optString("endLabel"),
          endTime = json.optString("endTime"),
          showUntil = showUntil,
      )
    }

    private fun parseChanukah(json: JSONObject): SavedChanukah? {
      val showFrom = parseWallClock(json.optString("showFrom")) ?: return null
      val showUntil = parseWallClock(json.optString("showUntil")) ?: return null
      return SavedChanukah(
          title = json.optString("title"),
          time = json.optString("time"),
          showFrom = showFrom,
          showUntil = showUntil,
      )
    }

    /** Reads "2026-12-25T16:12:00" as a time in the device's time zone. */
    private fun parseWallClock(value: String): Date? =
        try {
          SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US).parse(value)
        } catch (e: ParseException) {
          null
        }
  }
}
