struct Params { amount: f32, speed: f32 }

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
        let r = hash(vec2<f32>(n, 1.0), 251.0);
        let s = hash(vec2<f32>(n, 2.0), 253.0);
        let x = fract(r + t * 0.012 * (0.5 + s)) * aspect;
        let y = fract(s + sin(t * 0.4 + n) * 0.02);
        let tw = 0.5 + 0.5 * sin(t * (2.0 + r * 3.0) + n * 4.0);
        let d = length(p - vec2<f32>(x, y)) / 0.0035;
        light += exp(-d * d) * tw;
    }
    return vec4<f32>(c.rgb + vec3<f32>(0.9, 0.93, 1.0) * light * a, c.a);
}
