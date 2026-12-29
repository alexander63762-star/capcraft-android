struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = 0.0;
    for (var k: i32 = 0; k < 24; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 103.0);
        let s = hash(vec2<f32>(n, 2.0), 107.0);
        let y = 1.0 - fract(s + t * (0.08 + r * 0.12));
        let x = (r + sin(t * (1.0 + s) + n) * 0.03) * aspect;
        let d = length(p - vec2<f32>(x, y)) / (0.0025 + s * 0.004);
        light += exp(-d * d) * smoothstep(0.1, 0.9, y);
    }
    return vec4<f32>(c.rgb + params.color.rgb * light * a * 1.4, c.a);
}
