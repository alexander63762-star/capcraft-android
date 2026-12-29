struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 18; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 551.0);
        let x = fract(r) * aspect;
        let y = fract(hash(vec2<f32>(n, 2.0), 553.0) + t * (0.03 + r * 0.05));
        let d = (p - vec2<f32>(x, y)) / 0.012;
        let drop = exp(-dot(d, d) * 1.6);
        let trail = exp(-abs(d.x) * 2.2) * exp(d.y * 0.35) * step(d.y, 0.0);
        out += params.color.rgb * (drop * 0.7 + trail * 0.25) * a;
    }
    return vec4<f32>(out, c.a);
}
