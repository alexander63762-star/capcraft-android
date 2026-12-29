struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 20; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 401.0);
        let s = hash(vec2<f32>(n, 2.0), 403.0);
        let x = fract(r + sin(t * 0.7 + n * 1.9) * 0.03) * aspect;
        let y = fract(s + t * (0.07 + r * 0.05));
        let d = (p - vec2<f32>(x, y)) / (0.012 + s * 0.012);
        let m = exp(-abs(d.x) * 3.0) * exp(-abs(d.y) * 3.0) + exp(-dot(d, d) * 4.0) * 0.7;
        out = mix(out, params.color.rgb, clamp(m, 0.0, 1.0) * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
