struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    var prev = vec2<f32>(0.12 * aspect, 0.72);
    for (var k: i32 = 0; k < 7; k++) {
        let n = f32(k);
        let star = vec2<f32>((0.12 + n * 0.13) * aspect, 0.72 - hash(vec2<f32>(n, 1.0), 731.0) * 0.5);
        let d = length(p - star);
        light += vec3<f32>(0.9, 0.94, 1.0) * exp(-d / 0.008) * (0.7 + 0.3 * sin(t * 2.6 + n * 2.0));
        let seg = star - prev;
        let h = clamp(dot(p - prev, seg) / max(dot(seg, seg), 0.0001), 0.0, 1.0);
        let line_d = length(p - prev - seg * h);
        light += params.color.rgb * exp(-line_d / 0.0035) * 0.55;
        prev = star;
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}
