struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let wisp = 0.5 + 0.5 * sin(uv.x * 10.0 + t * 0.7 + sin(uv.y * 6.0) * 2.0);
    let base = smoothstep(0.72, 1.0, uv.y + wisp * 0.08);
    return vec4<f32>(mix(c.rgb, params.color.rgb, base * a * 0.55), c.a);
}
