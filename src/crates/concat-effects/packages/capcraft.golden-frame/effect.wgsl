struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let edge = min(min(p.x, aspect - p.x), min(uv.y, 1.0 - uv.y));
    let glow = exp(-abs(edge - 0.025) / 0.005) + exp(-abs(edge - 0.025) / 0.025) * 0.4;
    return vec4<f32>(c.rgb + params.color.rgb * glow * a * 1.1, c.a);
}
