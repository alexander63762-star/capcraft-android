struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let edge = min(min(p.x, aspect - p.x), min(uv.y, 1.0 - uv.y));
    let d = abs(edge - 0.025);
    let glow = exp(-d / 0.004) + exp(-d / 0.022) * 0.5;
    let tint = 0.5 + 0.5 * cos(vec3<f32>(0.0, 2.1, 4.2) + (uv.x + uv.y) * 3.0 + t * 2.0);
    return vec4<f32>(c.rgb + tint * glow * a * 1.3, c.a);
}
