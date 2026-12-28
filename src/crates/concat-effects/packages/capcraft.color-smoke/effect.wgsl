struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let q = p + vec2<f32>(sin(p.y * 4.0 + t * 0.7) * 0.08, cos(p.x * 3.0 - t * 0.5) * 0.06);
    let swirl = 0.5 + 0.5 * sin(q.x * 6.0 + sin(q.y * 8.0 + t * 0.6) * 2.6);
    let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + swirl * 4.0 + t * 0.4);
    return vec4<f32>(mix(c.rgb, tint, swirl * swirl * a * 0.45), c.a);
}
