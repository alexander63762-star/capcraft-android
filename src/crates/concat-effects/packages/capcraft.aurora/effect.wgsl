struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 3; k++) {
        let n = f32(k);
        let y = 0.18 + n * 0.08 + sin(uv.x * (4.0 + n * 2.0) + t * (0.5 + n * 0.2)) * 0.07;
        let d = uv.y - y;
        let band = exp(-d * d / select(0.0015, 0.012, d < 0.0));
        let streak = 0.7 + 0.3 * sin(uv.x * 38.0 + t * 1.3 + n);
        light += mix(params.color.rgb, vec3<f32>(0.5, 0.25, 1.0), n * 0.5) * band * streak * 0.5;
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}
