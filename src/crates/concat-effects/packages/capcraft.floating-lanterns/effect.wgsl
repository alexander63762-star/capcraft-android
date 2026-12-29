struct Params { amount: f32, speed: f32, color: vec4<f32> }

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
        let r = hash(vec2<f32>(n, 3.0), 531.0);
        let s = hash(vec2<f32>(n, 4.0), 533.0);
        let x = fract(r + sin(t * 0.9 + n * 2.3) * 0.025) * aspect;
        let y = 1.0 - fract(s + t * (0.05 + r * 0.04));
        let d = (p - vec2<f32>(x, y)) / (0.03 + s * 0.03);
        let m = (1.0 - smoothstep(0.8, 1.0, length(vec2<f32>(d.x, d.y * 0.85)))) * (0.7 + 0.3 * sin(d.y * 9.0)) + exp(-dot(d, d) * 0.8) * 0.45;
        let fade = sin(clamp(y, 0.0, 1.0) * 3.14159);
        out = mix(out, params.color.rgb, clamp(m, 0.0, 1.0) * fade * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
