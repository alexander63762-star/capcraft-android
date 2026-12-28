struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 14; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 581.0);
        let s = hash(vec2<f32>(n, 2.0), 583.0);
        let x = fract(r + sin(t * 0.7 + n * 1.9) * 0.03) * aspect;
        let y = fract(s + t * (0.07 + r * 0.05));
        let d = (p - vec2<f32>(x, y)) / (0.02 + s * 0.02);
        let m = exp(-dot(d, d) * 1.8) + exp(-dot(d - vec2<f32>(0.9, 0.4), d - vec2<f32>(0.9, 0.4)) * 6.0) * 0.8 + exp(-dot(d + vec2<f32>(0.8, 0.5), d + vec2<f32>(0.8, 0.5)) * 7.0) * 0.7;
        out = mix(out, 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + n * 2.4), clamp(m, 0.0, 1.0) * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
