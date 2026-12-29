struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let burst = step(0.72, hash(vec2<f32>(floor(t * 5.0), 2.0), 421.0));
    let off = (0.004 + 0.02 * burst) * a;
    let up = sample(clamp(uv + vec2<f32>(off, -off * 1.6), vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
    let down = sample(clamp(uv + vec2<f32>(-off, off * 1.6), vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
    var rgb = c.rgb;
    rgb.r = mix(rgb.r, up.r, 0.65 * a);
    rgb.b = mix(rgb.b, down.b, 0.65 * a);
    rgb += params.color.rgb * (up + down) * 0.12 * a * burst;
    let band = step(0.93, hash(vec2<f32>(floor(uv.y * 24.0), floor(t * 7.0)), 423.0));
    rgb = mix(rgb, vec3<f32>(down.g, up.r, c.b), band * 0.5 * a);
    return vec4<f32>(rgb, c.a);
}
