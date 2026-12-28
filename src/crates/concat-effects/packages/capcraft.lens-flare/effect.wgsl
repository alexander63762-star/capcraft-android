struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.5 * aspect, 0.5);
    let src = vec2<f32>(aspect * (0.72 + 0.09 * sin(t * 0.3)), 0.24 + 0.06 * cos(t * 0.23));
    let d = p - src;
    let core = exp(-dot(d, d) / 0.0016);
    let halo = exp(-abs(length(d) - 0.17) / 0.018);
    let streak = exp(-abs(d.y) / 0.007) * exp(-abs(d.x) / 0.5);
    var light = vec3<f32>(1.0, 0.9, 0.72) * (core * 1.4 + streak * 0.55)
        + vec3<f32>(0.55, 0.75, 1.0) * halo * 0.4;
    for (var k: i32 = 0; k < 5; k++) {
        let n = f32(k);
        let pos = mix(src, centre, 0.35 + n * 0.32);
        let gd = length(p - pos);
        let ghost = exp(-gd * gd / (0.0012 + n * 0.0009));
        light += mix(vec3<f32>(0.4, 0.9, 0.8), vec3<f32>(0.9, 0.5, 0.9), n * 0.25) * ghost * 0.35;
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}
