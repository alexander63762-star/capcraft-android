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
        let r = hash(vec2<f32>(n, 1.0), 870.0);
        let s = hash(vec2<f32>(n, 2.0), 872.0);
        let x = (r + sin(t + n * 1.7) * 0.02) * aspect;
        let y = 1.0 - fract(s + t * (0.04 + r * 0.04));
        let d = length(p - vec2<f32>(x, y));
        let ring = exp(-abs(d - 0.03 - s * 0.025) / 0.004);
        let tint = 0.6 + 0.4 * cos(vec3<f32>(0.0, 2.1, 4.2) + n * 1.3);
        out = mix(out, tint, clamp(ring, 0.0, 1.0) * a * 0.7);
    }
    return vec4<f32>(out, c.a);
}
