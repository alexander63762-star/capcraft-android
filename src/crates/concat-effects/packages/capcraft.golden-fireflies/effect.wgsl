struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
var light = 0.0;
    for (var k: i32 = 0; k < 20; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 231.0);
        let s = hash(vec2<f32>(n, 2.0), 233.0);
        let x = fract(r + sin(t * (0.3 + s * 0.4) + n) * 0.08) * aspect;
        let y = fract(s + cos(t * (0.25 + r * 0.35) + n * 2.0) * 0.06);
        let blink = 0.5 + 0.5 * sin(t * (1.5 + r * 2.0) + n * 3.0);
        let d = length(p - vec2<f32>(x, y)) / 0.006;
        light += exp(-d * d) * blink * blink;
    }
    return vec4<f32>(c.rgb + params.color.rgb * light * a * 1.2, c.a);
}
