struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    if (params.amount < 0.5) { return sample(uv); }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let zoom = 1.0 + 0.07 * a;
    let p = (uv - 0.5) / zoom;
    let ang = sin(t * 2.6) * 0.035 * a;
    let cs = cos(ang);
    let sn = sin(ang);
    let pivot = vec2<f32>(0.0, -0.55);
    let q = p - pivot;
    let r = vec2<f32>(q.x * cs - q.y * sn, q.x * sn + q.y * cs) + pivot;
    let at = clamp(r + 0.5, vec2<f32>(0.0), vec2<f32>(1.0));
    return sample(at);
}
