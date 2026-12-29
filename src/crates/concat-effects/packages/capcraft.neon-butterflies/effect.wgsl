struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 8; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 938.0);
        let s = hash(vec2<f32>(n, 2.0), 940.0);
        let x = fract(r + t * 0.03) * aspect;
        let y = 0.2 + s * 0.6 + sin(t * 2.0 + n * 2.0) * 0.05;
        let d = p - vec2<f32>(x, y);
        let wing = exp(-(abs(d.x) - 0.025) * (abs(d.x) - 0.025) / 0.0004 - d.y * d.y / 0.0006) * (0.6 + 0.4 * sin(t * 10.0 + n));
        out = out + params.color.rgb * wing * a * 0.9;
    }
    return vec4<f32>(out, c.a);
}
