struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let band_y = fract(t * 0.14);
    let d = abs(uv.y - band_y);
    let band = exp(-d / 0.035);
    let cell = vec2<f32>(floor(uv.x * 160.0), floor(uv.y * 220.0) + floor(frame.time * 24.0) * 57.0);
    let noise = (hash(cell, 271.0) - 0.5) * band;
    let wobble = sin(uv.y * 90.0 + t * 8.0) * 0.0015 * a;
    let base = sample(clamp(vec2<f32>(uv.x + wobble + noise * 0.03 * a, uv.y), vec2<f32>(0.0), vec2<f32>(1.0)));
    return vec4<f32>(base.rgb + vec3<f32>(noise * 0.35) * a, base.a);
}
