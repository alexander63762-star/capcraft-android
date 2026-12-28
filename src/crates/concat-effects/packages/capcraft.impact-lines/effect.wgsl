struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = p - vec2<f32>(0.5 * aspect, 0.5);
    let r = length(d);
    let ang = atan2(d.y, d.x);
    let spokes = pow(0.5 + 0.5 * sin(ang * 26.0 + floor(t * 6.0) * 1.7), 8.0);
    let ring = exp(-abs(r - 0.34 - sin(t * 5.0) * 0.03) / 0.07);
    return vec4<f32>(c.rgb + vec3<f32>(1.0) * spokes * ring * a * 0.7, c.a);
}
