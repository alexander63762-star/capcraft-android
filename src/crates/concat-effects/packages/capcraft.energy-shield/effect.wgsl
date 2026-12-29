struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = p - vec2<f32>(0.5 * aspect, 0.5);
    let r = length(d);
    let shell = exp(-abs(r - 0.36 - sin(t * 3.0) * 0.012) / 0.02);
    let hex = 0.5 + 0.5 * sin(p.x * 34.0 + sin(p.y * 30.0) * 2.0);
    let fill = smoothstep(0.38, 0.1, r) * hex * 0.18;
    let tint = params.color.rgb;
    return vec4<f32>(c.rgb + tint * (shell * 0.9 + fill) * a, c.a);
}
