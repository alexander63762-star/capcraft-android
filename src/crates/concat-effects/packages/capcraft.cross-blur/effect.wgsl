struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let radius = 0.004 + 0.028 * a;
    var sum = c.rgb * 2.0;
    var total = 2.0;
    for (var k: i32 = 0; k < 12; k++) {
        let s = (f32(k % 6) - 2.5) / 2.5;
        var off = vec2<f32>(s * radius / aspect, 0.0);
        if (k >= 6) { off = vec2<f32>(0.0, s * radius); }
        let tap = sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
        let lum = dot(tap, vec3<f32>(0.299, 0.587, 0.114));
        let w = (1.0 - abs(s) * 0.65) * (0.35 + 1.8 * smoothstep(0.45, 1.0, lum));
        sum += tap * w;
        total += w;
    }
    let crossed = sum / max(total, 0.001);
    return vec4<f32>(mix(c.rgb, crossed, clamp(a * 1.3, 0.0, 1.0)), c.a);
}
