struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 12; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 91.0);
        let s = hash(vec2<f32>(n, 2.0), 93.0);
        let x = (r + sin(t * 0.3 + n) * 0.05) * aspect;
        let y = fract(s - t * (0.01 + r * 0.02));
        let size = 0.02 + s * 0.04;
        let disc = 1.0 - smoothstep(size * 0.7, size, length(p - vec2<f32>(x, y)));
        let tint = 0.7 + 0.3 * cos(vec3<f32>(0.0, 2.1, 4.2) + r * 6.2832);
        light += tint * disc * (0.12 + 0.1 * sin(t + n));
    }
    return vec4<f32>(c.rgb + light * a * 1.4, c.a);
}
