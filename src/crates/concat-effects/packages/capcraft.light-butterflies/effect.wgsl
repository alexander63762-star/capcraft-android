struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
var light = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 8; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 311.0);
        let s = hash(vec2<f32>(n, 2.0), 313.0);
        let x = fract(r + t * 0.035 * (0.6 + s) + sin(t * 0.8 + n) * 0.05) * aspect;
        let y = fract(s + sin(t * (0.9 + r) + n * 2.4) * 0.07);
        let d = p - vec2<f32>(x, y);
        let flap = 0.35 + 0.65 * abs(sin(t * 9.0 + n * 3.0));
        let wing = length(vec2<f32>(abs(d.x) / flap, d.y) / vec2<f32>(0.03, 0.02));
        let m = exp(-wing * wing * 2.2);
        let tint = 0.6 + 0.4 * cos(vec3<f32>(0.0, 2.1, 4.2) + r * 6.2832);
        light += tint * m;
    }
    return vec4<f32>(c.rgb + light * a * 0.9, c.a);
}
