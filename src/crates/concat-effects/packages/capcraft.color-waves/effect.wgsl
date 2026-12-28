struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let w = sin(uv.x * 10.0 + t * 2.0) * sin(uv.y * 8.0 - t * 1.6);
    let tint = 0.6 + 0.4 * cos(vec3<f32>(0.0, 2.1, 4.2) + w * 2.0 + t);
    return vec4<f32>(mix(c.rgb, tint, (0.5 + 0.5 * w) * a * 0.3), c.a);
}
