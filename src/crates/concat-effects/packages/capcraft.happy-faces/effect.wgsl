struct Params { amount: f32, speed: f32, color: vec4<f32> }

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
        let r = hash(vec2<f32>(n, 3.0), 491.0);
        let s = hash(vec2<f32>(n, 4.0), 493.0);
        let x = fract(r + sin(t * 0.9 + n * 2.3) * 0.025) * aspect;
        let y = 1.0 - fract(s + t * (0.05 + r * 0.04));
        let d = (p - vec2<f32>(x, y)) / (0.026 + s * 0.026);
        let m = (1.0 - smoothstep(0.85, 1.0, length(d))) * (0.35 + 0.65 * step(0.25, length(d - vec2<f32>(-0.3, -0.2))) * step(0.25, length(d - vec2<f32>(0.3, -0.2))));
        let fade = sin(clamp(y, 0.0, 1.0) * 3.14159);
        out = mix(out, params.color.rgb, clamp(m, 0.0, 1.0) * fade * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
