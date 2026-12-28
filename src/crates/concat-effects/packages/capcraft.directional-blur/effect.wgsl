struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let ang = 0.65 * sin(t * 0.35);
    let dir = vec2<f32>(cos(ang), sin(ang));
    let reach = 0.005 + 0.04 * a;
    var sum = vec3<f32>(0.0);
    var total = 0.0;
    for (var k: i32 = 0; k < 10; k++) {
        let s = f32(k) / 9.0 * 2.0 - 1.0;
        let off = dir * (s * reach) / vec2<f32>(aspect, 1.0);
        let w = exp(-s * s * 2.2);
        sum += sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb * w;
        total += w;
    }
    let smeared = sum / max(total, 0.001);
    return vec4<f32>(mix(c.rgb, smeared, clamp(a * 1.2, 0.0, 1.0)), c.a);
}
