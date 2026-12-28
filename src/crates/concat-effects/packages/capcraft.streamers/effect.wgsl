struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 12; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 511.0);
        let x = fract(r + sin(t * 0.8 + n) * 0.02) * aspect;
        let y = fract(hash(vec2<f32>(n, 2.0), 513.0) + t * (0.05 + r * 0.04));
        let d = p - vec2<f32>(x, y);
        let curl = exp(-abs(d.x - sin(d.y * 42.0 + t * 3.0 + n) * 0.02) / 0.006) * exp(-abs(d.y) / 0.09);
        let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + n * 1.8);
        out = mix(out, tint, clamp(curl, 0.0, 1.0) * a * 0.85);
    }
    return vec4<f32>(out, c.a);
}
