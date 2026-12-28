struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let radius = 0.003 + 0.02 * a;
    var sum = vec3<f32>(0.0);
    var total = 0.0;
    for (var k: i32 = 0; k < 12; k++) {
        let n = f32(k);
        let ang = n * 2.399963 + t * 0.05;
        let rad = sqrt((n + 0.5) / 12.0) * radius;
        let off = vec2<f32>(cos(ang) * rad / aspect, sin(ang) * rad);
        let tap = sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
        let lum = dot(tap, vec3<f32>(0.299, 0.587, 0.114));
        let w = 1.0 + 2.2 * smoothstep(0.55, 1.0, lum);
        sum += tap * w;
        total += w;
    }
    let blurred = sum / max(total, 0.001);
    return vec4<f32>(mix(c.rgb, blurred, clamp(a * 1.25, 0.0, 1.0)), c.a);
}
