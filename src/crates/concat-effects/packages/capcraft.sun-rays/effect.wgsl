struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = p - vec2<f32>(0.15 * aspect, -0.1);
    let angle = atan2(d.y, d.x);
    let rays = max(sin(angle * 17.0 + t) * 0.6 + sin(angle * 29.0 - t * 0.7) * 0.4, 0.0);
    let fall = 1.0 - smoothstep(0.1, 1.2, length(d));
    let light = params.color.rgb * (rays * 0.6 + 0.2) * fall * a;
    return vec4<f32>(c.rgb + light, c.a);
}
