struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    if (params.amount < 0.5) { return sample(uv); }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let swing = sin(t * 0.35);
    let zoom = 1.12 + swing * 0.07 * a;
    var p = (uv - 0.5) / zoom;
    let tilt = swing * 0.05 * a;
    p.x += p.y * tilt;
    p.y += p.x * tilt * 0.4;
    let pan = vec2<f32>(sin(t * 0.22) * 0.02, cos(t * 0.18) * 0.014) * a;
    let at = clamp(p + 0.5 + pan, vec2<f32>(0.0), vec2<f32>(1.0));
    return sample(at);
}
