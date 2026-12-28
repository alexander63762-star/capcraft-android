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
    let ang = atan2(d.y, d.x);
    let rad = length(d);
    let quv = vec2<f32>(fract(ang / 6.2831853 + 0.5 + t * 0.015), clamp(rad * 1.55, 0.0, 1.0));
    let unwrapped = sample(quv).rgb;
    return vec4<f32>(mix(c.rgb, unwrapped, a), c.a);
}
