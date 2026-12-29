struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let origin = vec2<f32>(0.08 * aspect, 0.3);
    let d = p - origin;
    let ang = atan2(d.y, d.x);
    let sweep = sin(t * 0.55) * 0.5;
    let beam = exp(-abs(ang - sweep) / 0.11) * exp(-length(d) / 1.1) * step(0.0, d.x);
    let lamp = exp(-length(d) / 0.03);
    return vec4<f32>(c.rgb + params.color.rgb * (beam * 0.75 + lamp) * a, c.a);
}
