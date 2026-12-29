struct Params { amount: f32, speed: f32, color: vec4<f32> }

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
    let ring = exp(-abs(r - 0.34) / 0.012) + exp(-abs(r - 0.27) / 0.01) * 0.7;
    let glyphs = step(0.55, hash(vec2<f32>(floor((ang + 3.14159) * 5.1 + t * 0.8), 1.0), 721.0));
    let band = exp(-abs(r - 0.305) / 0.028) * glyphs;
    return vec4<f32>(c.rgb + params.color.rgb * (ring + band * 1.2) * a * 0.85, c.a);
}
