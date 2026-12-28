struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let tick = floor(frame.time * (4.0 + params.speed / 100.0 * 10.0));
    let band = floor(uv.y * 14.0);
    let torn = step(0.72, hash(vec2<f32>(band, tick), 261.0));
    let shift = (hash(vec2<f32>(band, tick), 263.0) - 0.5) * 0.09 * a * torn;
    let split = 0.014 * a;
    let q = clamp(vec2<f32>(uv.x + shift, uv.y), vec2<f32>(0.0), vec2<f32>(1.0));
    let r = sample(clamp(q + vec2<f32>(split, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).r;
    let b = sample(clamp(q - vec2<f32>(split, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).b;
    return vec4<f32>(r, c.g, b, c.a);
}
