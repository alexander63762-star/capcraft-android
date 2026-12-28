struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let cell = floor(p * 26.0);
    let seed = hash(cell, 651.0);
    let on = step(0.93, seed) * (0.55 + 0.45 * sin(t * 4.0 + seed * 30.0));
    let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + seed * 12.0);
    return vec4<f32>(c.rgb + tint * on * a * 0.85, c.a);
}
