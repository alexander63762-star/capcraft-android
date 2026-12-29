struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    let centre = vec2<f32>(0.5 * aspect, 0.5);
    for (var k: i32 = 0; k < 24; k++) {
        let n = f32(k);
        let r0 = hash(vec2<f32>(n, 1.0), 631.0);
        let rad = 0.06 + fract(r0 + t * 0.05) * 0.42;
        let ang = r0 * 40.0 + t * (1.6 - rad * 1.8);
        let pos = centre + vec2<f32>(cos(ang), sin(ang)) * rad;
        let d = length(p - pos) / 0.006;
        light += params.color.rgb * exp(-d * d) * (1.1 - rad);
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}
