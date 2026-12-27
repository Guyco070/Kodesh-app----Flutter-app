package com.pressondev.kodesh

import android.content.SharedPreferences
import java.text.ParseException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import org.json.JSONException
import org.json.JSONObject

/** One Shabbat as the Flutter app saved it. */
data class SavedShabbat(
    val title: String,
    val date: String,
    val candlesTime: String,
    val havdalahTime: String,
    val havdalahAt: Date,
)

/**
 * The coming Shabbatot the Flutter app saved last. The names match
 * ShabbatWidgetKeys in lib/helpers/shabbat_widget_data.dart.
 */
data class SavedShabbatot(
    val city: String,
    val language: String,
    val candlesLabel: String,
    val havdalahLabel: String,
    val staleText: String,
    val shabbatot: List<SavedShabbat>,
) {
  /** The Shabbat to show at [now]: the current one until havdalah, then the next. */
  fun next(now: Date): SavedShabbat? = shabbatot.firstOrNull { it.havdalahAt.after(now) }

  companion object {
    private const val STORAGE_KEY = "kodesh_shabbatot"

    /** Null before the app has loaded any times. */
    fun load(data: SharedPreferences): SavedShabbatot? {
      val raw = data.getString(STORAGE_KEY, null) ?: return null
      return try {
        val json = JSONObject(raw)
        val list = json.getJSONArray("shabbatot")
        SavedShabbatot(
            city = json.optString("city"),
            language = json.optString("language"),
            candlesLabel = json.optString("candlesLabel"),
            havdalahLabel = json.optString("havdalahLabel"),
            staleText = json.optString("staleText"),
            shabbatot = (0 until list.length()).mapNotNull { parse(list.getJSONObject(it)) },
        )
      } catch (e: JSONException) {
        null
      }
    }

    private fun parse(json: JSONObject): SavedShabbat? {
      val havdalahAt = parseWallClock(json.optString("havdalahAt")) ?: return null
      return SavedShabbat(
          title = json.optString("title"),
          date = json.optString("date"),
          candlesTime = json.optString("candlesTime"),
          havdalahTime = json.optString("havdalahTime"),
          havdalahAt = havdalahAt,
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
