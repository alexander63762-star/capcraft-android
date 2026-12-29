struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    if (params.amount < 0.5) { return sample(uv); }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let zoom = 1.0 + 0.05 * a;
    let base = (uv - 0.5) / zoom + 0.5;
    let w1 = sin(t * 2.1) + sin(t * 3.7 + 1.3) * 0.6;
    let w2 = cos(t * 1.7 + 0.6) + sin(t * 2.9) * 0.6;
    let sway = vec2<f32>(w1, w2) * 0.006 * a;
    let ripple = sin((uv.y * 14.0) + t * 2.4) * 0.0022 * a;
    let at = clamp(base + sway + vec2<f32>(ripple, 0.0), vec2<f32>(0.0), vec2<f32>(1.0));
    return sample(at);
}
