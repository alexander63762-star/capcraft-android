struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let q = p + vec2<f32>(sin(t * 0.3 + p.y * 3.0) * 0.06, cos(t * 0.24 + p.x * 2.0) * 0.05);
    let cloud = 0.5 + 0.5 * sin(q.x * 5.0 + sin(q.y * 7.0 + t * 0.4) * 2.2);
    let cloud2 = 0.5 + 0.5 * sin(q.y * 6.0 - t * 0.3 + sin(q.x * 4.0) * 2.0);
    let neb = cloud * cloud2;
    let tint = mix(params.color.rgb, vec3<f32>(0.95, 0.35, 0.75), neb);
    let stars = step(0.997, hash(floor(p * 90.0), 421.0));
    return vec4<f32>(c.rgb + tint * neb * a * 0.45 + vec3<f32>(1.0) * stars * a * 0.7, c.a);
}
