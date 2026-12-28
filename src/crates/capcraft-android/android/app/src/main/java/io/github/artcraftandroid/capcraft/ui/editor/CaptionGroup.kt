package io.github.artcraftandroid.capcraft.ui.editor

import org.json.JSONArray
import org.json.JSONObject

/**
 * Moving and sizing captions as a group: dragging or pinching one caption in the preview, or
 * sliding its position or zoom in Basic, takes every other caption with it - the same
 * displacement, and the same scale - so the words stay where the user put them as a set.
 * There is no tick-box on those routes, so a caption always moves its group; a clip that is
 * not a caption is never touched here.
 *
 * A gesture works from a snapshot taken before it starts ([captionBases]): the selected clip
 * is sent live as it always was, and the rest of the group is sent once, when the gesture
 * ends, under the same gesture name, so the whole move is one undo step and a long caption
 * list is not rewritten on every pointer event. Only the selected caption is on screen while
 * it moves, so nothing visible waits for the release.
 */

/** One key of a caption, as its clip JSON holds it, ease and all. */
internal data class CaptionKey(val property: String, val at: Double, val value: Double, val ease: Any?)

/** Where a caption sat before a group gesture: its constants and the keys that ride over them. */
internal data class CaptionBase(
    val id: String,
    val offsetX: Double,
    val offsetY: Double,
    val scale: Double,
    val keys: List<CaptionKey>,
)

/**
 * The other captions as they are now, when [clipId] is one of them; empty for any other clip,
 * which is what keeps non-captions exactly as they were. Call before the gesture's first edit
 * lands, so the snapshot is where the group started.
 */
internal fun captionBases(vm: EditorViewModel, clipId: String): List<CaptionBase> {
    if (clipId !in vm.captions) return emptyList()
    return vm.captions.mapNotNull { id ->
        if (id == clipId) return@mapNotNull null
        val json = vm.clipJson(id) ?: return@mapNotNull null
        val keys = json.optJSONArray("keys") ?: JSONArray()
        CaptionBase(
            id = id,
            offsetX = json.optDouble("offsetX", 0.0),
            offsetY = json.optDouble("offsetY", 0.0),
            scale = json.optDouble("scale", 1.0),
            keys = (0 until keys.length()).mapNotNull { i ->
                val key = keys.optJSONObject(i) ?: return@mapNotNull null
                val property = key.optString("property")
                // only the placement rides with the group; opacity, rotation and the rest stay
                if (property !in setOf("offsetX", "offsetY", "scale")) return@mapNotNull null
                CaptionKey(property, key.optDouble("at"), key.optDouble("value"), key.opt("ease"))
            },
        )
    }
}

/**
 * The commands that take [bases] by the selected caption's move: [dx]/[dy] added to each
 * caption's own place (null leaves that axis), and [scale] set on each when given.
 *
 * A keyed property no longer reads its constant, so the keys ride too or an animated caption
 * would stay behind: offset keys shift by the same displacement and scale keys multiply by
 * [scaleRatio] (the selected caption's new scale over its old), which keeps an animation's
 * shape - a pop still pops - while its resting size becomes the group's. The constants are
 * written as well, so reapplying an animation later starts from the new place and size.
 */
internal fun captionGroupCommands(
    bases: List<CaptionBase>,
    dx: Double?,
    dy: Double?,
    scale: Double?,
    scaleRatio: Double = 1.0,
): JSONArray {
    val batch = JSONArray()
    // an axis that did not move is left alone, keys and all
    val moveX = dx?.takeIf { it != 0.0 }
    val moveY = dy?.takeIf { it != 0.0 }
    if (moveX == null && moveY == null && scale == null) return batch
    for (base in bases) {
        val transform = JSONObject().put("op", "setClipTransform").put("clipId", base.id)
        if (moveX != null) transform.put("offsetX", base.offsetX + moveX)
        if (moveY != null) transform.put("offsetY", base.offsetY + moveY)
        if (scale != null) transform.put("scale", scale)
        batch.put(transform)
        for (key in base.keys) {
            val value: Double? = when (key.property) {
                "offsetX" -> moveX?.let { key.value + it }
                "offsetY" -> moveY?.let { key.value + it }
                else -> if (scale == null) null else key.value * scaleRatio
            }
            if (value == null) continue
            val command = JSONObject().put("op", "setClipKey").put("clipId", base.id)
                .put("property", key.property).put("at", key.at).put("value", value)
            if (key.ease != null && key.ease != JSONObject.NULL) command.put("ease", key.ease)
            batch.put(command)
        }
    }
    return batch
}

/** Sends [captionGroupCommands] as one batch under [gesture], folding into that gesture's undo step. */
internal fun pushCaptionGroup(
    vm: EditorViewModel,
    bases: List<CaptionBase>,
    dx: Double?,
    dy: Double?,
    scale: Double?,
    scaleRatio: Double = 1.0,
    gesture: String?,
) {
    val batch = captionGroupCommands(bases, dx, dy, scale, scaleRatio)
    if (batch.length() > 0) {
        vm.command(JSONObject().put("op", "batch").put("commands", batch), gesture)
    }
}
