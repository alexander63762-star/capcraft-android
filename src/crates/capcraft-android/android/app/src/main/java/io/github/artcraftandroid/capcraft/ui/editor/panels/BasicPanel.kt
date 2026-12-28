package io.github.artcraftandroid.capcraft.ui.editor.panels

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.produceState
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import io.github.artcraftandroid.capcraft.core.ClipBox
import io.github.artcraftandroid.capcraft.engine.Threads
import io.github.artcraftandroid.capcraft.ui.Glyph
import io.github.artcraftandroid.capcraft.ui.LucideIcons
import io.github.artcraftandroid.capcraft.ui.Palette
import io.github.artcraftandroid.capcraft.ui.Type
import io.github.artcraftandroid.capcraft.ui.editor.CaptionBase
import io.github.artcraftandroid.capcraft.ui.editor.EditorViewModel
import io.github.artcraftandroid.capcraft.ui.editor.captionBases
import io.github.artcraftandroid.capcraft.ui.editor.captionGroupCommands
import io.github.artcraftandroid.capcraft.ui.editor.pushCaptionGroup
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject

/**
 * Basic, Transform's Advanced: where the selected clip sits on rulers. Position across and up (in
 * hundredths of the frame), Zoom (per cent) and Rotate (degrees); a clip with keyframes is set at
 * its key under the playhead, added there if missing. A caption's position and zoom move and
 * size every caption together (see CaptionGroup.kt); its rotation stays its own.
 */
@Composable
fun BasicPanel(vm: EditorViewModel) {
    val clip = vm.selectedClip ?: run { vm.panel = null; return }
    var tab by remember { mutableIntStateOf(0) }
    val session = vm.session
    val playhead = vm.playhead
    // where the clip is at the playhead, keys and all
    val box by produceState<ClipBox?>(null, session, vm.timeline?.revision, playhead, clip.id) {
        val s = session ?: return@produceState
        value = withContext(Threads.commands) { runCatching { s.clipBoxes(playhead) }.getOrDefault(emptyList()) }.firstOrNull { it.clipId == clip.id }
    }
    val json = remember(clip.json) { vm.clipJson(clip.id) ?: JSONObject() }
    val x = box?.offsetX ?: json.optDouble("offsetX", 0.0)
    val y = box?.offsetY ?: json.optDouble("offsetY", 0.0)
    val scale = box?.scale ?: json.optDouble("scale", 1.0)
    val rotation = json.optDouble("rotation", 0.0).takeIf { clip.keysUs.isEmpty() } ?: (box?.rotation ?: 0.0)

    // a caption's position and zoom are its whole group's: the other captions as they sat
    // when the ruler started moving, and where the selected one started and ended, so the
    // group can be sent once on release under the ruler's own gesture (see CaptionGroup.kt)
    var groupBases by remember(clip.id) { mutableStateOf<List<CaptionBase>?>(null) }
    var groupProperty by remember(clip.id) { mutableStateOf<String?>(null) }
    var groupGesture by remember(clip.id) { mutableStateOf<String?>(null) }
    var groupFrom by remember(clip.id) { mutableStateOf(0.0) }
    var groupTo by remember(clip.id) { mutableStateOf(0.0) }

    /** Sets the clip's [property] to [value]: on its key under the playhead when it has keys. */
    fun set(property: String, value: Double, gesture: String?) {
        if (property in setOf("offsetX", "offsetY", "scale") && groupBases == null) {
            val bases = captionBases(vm, clip.id)
            if (bases.isNotEmpty()) {
                groupBases = bases
                groupProperty = property
                groupGesture = gesture
                groupFrom = when (property) {
                    "offsetX" -> x
                    "offsetY" -> y
                    else -> scale
                }
            }
        }
        if (groupProperty == property) groupTo = value
        if (clip.keysUs.isNotEmpty()) {
            val at = ((vm.playhead - clip.startUs).toDouble() / clip.durationUs.coerceAtLeast(1)).coerceIn(0.0, 1.0)
            vm.command(
                JSONObject().put("op", "setClipKey").put("clipId", clip.id).put("property", property).put("at", at).put("value", value),
                gesture,
            )
        } else {
            vm.command(JSONObject().put("op", "setClipTransform").put("clipId", clip.id).put(property, value), gesture)
        }
    }

    /** A ruler released: the caption group follows by the same move, then the gesture ends. */
    fun finish() {
        val bases = groupBases
        if (bases != null) {
            when (groupProperty) {
                "offsetX" -> pushCaptionGroup(vm, bases, groupTo - groupFrom, null, null, gesture = groupGesture)
                "offsetY" -> pushCaptionGroup(vm, bases, null, groupTo - groupFrom, null, gesture = groupGesture)
                "scale" -> pushCaptionGroup(
                    vm, bases, null, null, groupTo,
                    if (groupFrom > 0) groupTo / groupFrom else 1.0, groupGesture,
                )
            }
        }
        groupBases = null
        groupProperty = null
        groupGesture = null
        vm.endGesture()
    }

    fun reset() {
        // a caption's group resets with it, by the same displacement and to the same scale,
        // all in the one batch so it stays one undo step; the turn reset is the selected
        // caption's own, as a twist is
        val group = captionGroupCommands(
            captionBases(vm, clip.id), -x, -y, 1.0,
            if (scale > 0) 1.0 / scale else 1.0,
        )
        val batch = JSONArray()
        if (clip.keysUs.isNotEmpty()) {
            listOf("offsetX" to 0.0, "offsetY" to 0.0, "scale" to 1.0, "rotation" to 0.0).forEach { (p, v) ->
                val at = ((vm.playhead - clip.startUs).toDouble() / clip.durationUs.coerceAtLeast(1)).coerceIn(0.0, 1.0)
                batch.put(JSONObject().put("op", "setClipKey").put("clipId", clip.id).put("property", p).put("at", at).put("value", v))
            }
        } else {
            batch.put(
                JSONObject().put("op", "setClipTransform").put("clipId", clip.id)
                    .put("offsetX", 0.0).put("offsetY", 0.0).put("scale", 1.0).put("rotation", 0.0),
            )
        }
        for (i in 0 until group.length()) batch.put(group.getJSONObject(i))
        vm.command(JSONObject().put("op", "batch").put("commands", batch))
    }

    PanelFrame("Basic", vm, height = 210.dp, left = {
        Row(Modifier.clickable(onClick = ::reset).padding(vertical = 8.dp, horizontal = 2.dp), verticalAlignment = Alignment.CenterVertically) {
            Glyph(LucideIcons.RotateCcw, Palette.DockText, size = 18.dp)
            Spacer(Modifier.width(6.dp))
            Text("Reset", style = Type.Body.copy(color = Palette.DockText))
        }
    }) {
        Row(Modifier.fillMaxWidth().height(48.dp).padding(horizontal = 6.dp), verticalAlignment = Alignment.CenterVertically) {
            listOf("Position", "Zoom", "Rotate").forEachIndexed { i, t ->
                Text(
                    t,
                    style = Type.Body.copy(
                        color = if (i == tab) Palette.Text else Palette.TextSecondary,
                        fontWeight = if (i == tab) FontWeight.SemiBold else FontWeight.Normal,
                    ),
                    modifier = Modifier.clickable { tab = i }.padding(horizontal = 10.dp, vertical = 12.dp),
                )
            }
        }
        Column(Modifier.fillMaxWidth().weight(1f), verticalArrangement = Arrangement.Center) {
            when (tab) {
                0 -> {
                    RulerRow("X axis", (x * 100).toFloat(), -300f..300f, { set("offsetX", it / 100.0, "basic-x") }, ::finish)
                    RulerRow("Y axis", (-y * 100).toFloat(), -300f..300f, { set("offsetY", -it / 100.0, "basic-y") }, ::finish)
                }
                1 -> RulerRow(null, (scale * 100).toFloat(), 5f..800f, { set("scale", it / 100.0, "basic-zoom") }, ::finish, unit = "%")
                else -> RulerRow(null, rotation.toFloat(), -180f..180f, { set("rotation", it.toDouble(), "basic-rotate") }, ::finish, unit = "°")
            }
        }
    }
}
