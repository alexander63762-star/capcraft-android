struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
var out = c.rgb;
    for (var k: i32 = 0; k < 18; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 201.0);
        let s = hash(vec2<f32>(n, 2.0), 203.0);
        let x = (fract(r + sin(t * 0.8 + n) * 0.02)) * aspect;
        let y = fract(s + t * (0.06 + r * 0.05));
        let d = (p - vec2<f32>(x, y)) / (0.018 + s * 0.012);
        let q = vec2<f32>(d.x, -d.y + 0.25);
        let base = q.x * q.x + q.y * q.y - 0.55;
        let heart = base * base * base - q.x * q.x * q.y * q.y * q.y;
        let m = 1.0 - smoothstep(-0.04, 0.04, heart);
        out = mix(out, params.color.rgb, m * a * 0.9);
    }
    return vec4<f32>(out, c.a);
}
