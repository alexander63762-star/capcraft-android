struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let graded = c.rgb * vec3<f32>(1.08, 1.0, 0.9) + vec3<f32>(0.03, 0.01, 0.0);
    return vec4<f32>(mix(c.rgb, graded, a), c.a);
}
