struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = c.rgb;
    for (var k: i32 = 0; k < 16; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 461.0);
        let s = hash(vec2<f32>(n, 2.0), 463.0);
        let x = fract(r + sin(t * 0.7 + n * 1.9) * 0.03) * aspect;
        let y = fract(s + t * (0.07 + r * 0.05));
        let d = (p - vec2<f32>(x, y)) / (0.014 + s * 0.014);
        let m = (1.0 - smoothstep(0.75, 0.95, length(vec2<f32>(d.x * (1.4 + sin(t * 6.0 + n * 2.0) * 0.9), d.y)))) * (0.75 + 0.25 * sin(t * 6.0 + n * 2.0));
        out = mix(out, params.color.rgb, clamp(m, 0.0, 1.0) * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
