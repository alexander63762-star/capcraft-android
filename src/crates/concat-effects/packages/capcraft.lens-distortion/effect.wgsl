struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.5 * aspect, 0.5);
    let d = p - centre;
    let r2 = dot(d, d);
    let k = a * 0.85 * sin(t * 0.55);
    let lo = vec2<f32>(0.0);
    let hi = vec2<f32>(1.0);
    let q = centre + d * (1.0 + k * r2);
    let qr = centre + d * (1.0 + k * r2 * 1.06);
    let qb = centre + d * (1.0 + k * r2 * 0.94);
    let r = sample(clamp(vec2<f32>(qr.x / aspect, qr.y), lo, hi)).r;
    let g = sample(clamp(vec2<f32>(q.x / aspect, q.y), lo, hi)).g;
    let b = sample(clamp(vec2<f32>(qb.x / aspect, qb.y), lo, hi)).b;
    return vec4<f32>(vec3<f32>(r, g, b), c.a);
}
