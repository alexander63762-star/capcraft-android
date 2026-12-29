struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let cols = 36.0;
    let col = floor(uv.x * cols);
    let seed = hash(vec2<f32>(col, 1.0), 291.0);
    let fall = fract(seed + t * (0.25 + seed * 0.45));
    let head = 1.0 - fall;
    let trail = exp(-abs(uv.y - head) / 0.14) * step(head, uv.y + 0.14);
    let cell = vec2<f32>(col, floor(uv.y * 42.0) + floor(frame.time * 8.0));
    let glyph = step(0.45, hash(cell, 293.0));
    let gate = step(0.35, seed);
    return vec4<f32>(c.rgb + params.color.rgb * trail * glyph * gate * a * 0.8, c.a);
}
