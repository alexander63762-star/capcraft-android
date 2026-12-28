struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var cloud = 0.0;
    for (var k: i32 = 0; k < 8; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 451.0);
        let x = fract(r + t * 0.016 * (0.6 + r)) * (aspect + 0.5) - 0.25;
        let y = 0.86 + hash(vec2<f32>(n, 2.0), 453.0) * 0.1;
        let d = vec2<f32>((p.x - x) * 0.55, p.y - y);
        cloud = max(cloud, exp(-dot(d, d) / 0.012));
    }
    let tint = mix(vec3<f32>(1.0, 0.9, 0.95), vec3<f32>(1.0), cloud);
    return vec4<f32>(mix(c.rgb, tint, clamp(cloud, 0.0, 1.0) * a * 0.85), c.a);
}
