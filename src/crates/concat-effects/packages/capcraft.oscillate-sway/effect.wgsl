struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    if (params.amount < 0.5) { return sample(uv); }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let zoom = 1.0 + 0.06 * a;
    let base = (uv - 0.5) / zoom + 0.5;
    let ang = t * 2.2;
    let drift = vec2<f32>(cos(ang), sin(ang)) * 0.012 * a;
    let breathe = 1.0 + sin(t * 1.1) * 0.01 * a;
    let at = clamp((base - 0.5) / breathe + 0.5 + drift, vec2<f32>(0.0), vec2<f32>(1.0));
    return sample(at);
}
