struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 10; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 3.0), 501.0);
        let s = hash(vec2<f32>(n, 4.0), 503.0);
        let x = fract(r + sin(t * 0.9 + n * 2.3) * 0.025) * aspect;
        let y = 1.0 - fract(s + t * (0.05 + r * 0.04));
        let d = (p - vec2<f32>(x, y)) / (0.035 + s * 0.035);
        let m = 1.0 - smoothstep(0.8, 1.0, length(vec2<f32>(d.x, d.y * 0.8))) + exp(-abs(d.x + sin(d.y * 3.0 + t * 2.0 + n) * 0.15) * 8.0) * step(0.8, d.y) * step(d.y, 2.6) * 0.7;
        let fade = sin(clamp(y, 0.0, 1.0) * 3.14159);
        out = mix(out, 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + n * 2.2), clamp(m, 0.0, 1.0) * fade * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
