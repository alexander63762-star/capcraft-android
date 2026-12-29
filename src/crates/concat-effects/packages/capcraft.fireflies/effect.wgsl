struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    var light = 0.0;
    for (var k: i32 = 0; k < 36; k++) {
        let n = f32(k);
        let a = hash(vec2<f32>(n, 1.0), 3.0);
        let b = hash(vec2<f32>(n, 2.0), 5.0);
        let x = a + sin(t * (0.3 + b * 0.5) + n) * 0.06;
        let y = fract(b - t * (0.01 + a * 0.02)) + cos(t * (0.4 + a * 0.4) + n) * 0.03;
        let d = length(vec2<f32>((uv.x - x) * aspect, uv.y - y));
        let blink = 0.5 + 0.5 * sin(t * (1.0 + a * 2.0) + b * 6.2832);
        let halo = d / 0.014;
        light += (exp(-halo * halo) * 0.6 + 1.0 - smoothstep(0.001, 0.005, d)) * blink;
    }
    let glow = params.color.rgb * light * params.amount / 100.0;
    return vec4<f32>(c.rgb + glow, c.a);
}
