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
        let r = hash(vec2<f32>(n, 1.0), 221.0);
        let s = hash(vec2<f32>(n, 2.0), 223.0);
        let x = fract(r + sin(t * 0.5 + n) * 0.04) * aspect;
        let y = 1.0 - fract(s + t * (0.03 + r * 0.04));
        let size = 0.025 + s * 0.045;
        let d = length(p - vec2<f32>(x, y));
        let rim = exp(-abs(d - size) / 0.003);
        let tint = 0.6 + 0.4 * cos(vec3<f32>(0.0, 2.1, 4.2) + r * 6.2832 + t);
        out += tint * rim * a * 0.55;
    }
    return vec4<f32>(out, c.a);
}
