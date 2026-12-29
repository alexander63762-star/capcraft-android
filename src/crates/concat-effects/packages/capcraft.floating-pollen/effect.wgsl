struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 22; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 5.0), 681.0);
        let s = hash(vec2<f32>(n, 6.0), 683.0);
        let x = fract(r + sin(t * 0.6 + n * 1.7) * 0.03) * aspect;
        let y = 1.0 - fract(s + t * (0.03 + r * 0.04));
        let d = length(p - vec2<f32>(x, y)) / (0.004 + s * 0.004);
        let tw = 0.6 + 0.4 * sin(t * 3.0 + n * 2.7);
        light += params.color.rgb * exp(-d * d) * tw;
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}
