struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let band = exp(-abs(uv.y - (0.25 + uv.x * 0.5 + sin(uv.x * 5.0) * 0.03)) / 0.13);
    let cell = floor(p * 110.0);
    let star = step(0.985, hash(cell, 431.0)) * (0.6 + 0.4 * sin(t * 2.0 + hash(cell, 433.0) * 20.0));
    let dust = 0.5 + 0.5 * sin(p.x * 14.0 + sin(p.y * 18.0) * 3.0);
    let glow = band * (0.25 + dust * 0.35);
    return vec4<f32>(c.rgb + params.color.rgb * (glow + star * (0.3 + band)) * a, c.a);
}
