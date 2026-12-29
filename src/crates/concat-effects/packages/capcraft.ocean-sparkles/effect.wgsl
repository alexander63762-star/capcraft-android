struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let wave = sin(uv.x * 30.0 + sin(uv.y * 22.0 + t * 1.8) * 2.2 + t * 2.2);
    let glint = pow(max(wave, 0.0), 14.0);
    let depth = smoothstep(0.35, 1.0, uv.y);
    return vec4<f32>(c.rgb + params.color.rgb * glint * depth * a * 0.9, c.a);
}
