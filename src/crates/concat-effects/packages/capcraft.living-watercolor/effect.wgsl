struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let q = uv + vec2<f32>(sin(uv.y * 9.0 + t * 0.5), cos(uv.x * 8.0 - t * 0.4)) * 0.012;
    let base = sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
    let wash = 0.5 + 0.5 * sin(uv.x * 5.0 + sin(uv.y * 6.0 + t * 0.4) * 2.4);
    let tint = mix(params.color.rgb, vec3<f32>(1.0, 0.65, 0.8), wash);
    let soft = mix(base.rgb, tint, wash * 0.28);
    return vec4<f32>(mix(c.rgb, soft, a * 0.85), c.a);
}
