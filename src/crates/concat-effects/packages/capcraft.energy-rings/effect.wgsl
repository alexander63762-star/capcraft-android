struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = length(p - vec2<f32>(0.5 * aspect, 0.5));
    var light = 0.0;
    for (var k: i32 = 0; k < 3; k++) {
        let q = fract(t * 0.45 + f32(k) / 3.0);
        let off = abs(d - q * 0.75);
        light += (exp(-off / 0.004) + exp(-off / 0.025) * 0.3) * (1.0 - q);
    }
    return vec4<f32>(c.rgb + params.color.rgb * light * a, c.a);
}
