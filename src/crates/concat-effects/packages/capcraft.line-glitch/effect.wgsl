struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let row = floor(uv.y * 90.0);
    let gate = step(0.86, hash(vec2<f32>(row, floor(t * 8.0)), 451.0));
    let shift = (hash(vec2<f32>(row, floor(t * 8.0)), 453.0) - 0.5) * 0.12 * gate * a;
    let at = clamp(vec2<f32>(uv.x + shift, uv.y), vec2<f32>(0.0), vec2<f32>(1.0));
    var rgb = sample(at).rgb;
    let gray = dot(rgb, vec3<f32>(0.299, 0.587, 0.114));
    rgb = mix(rgb, vec3<f32>(gray), gate * 0.8 * a);
    let line = step(0.97, hash(vec2<f32>(row, floor(t * 8.0)), 455.0));
    rgb = mix(rgb, params.color.rgb, line * 0.85 * a);
    return vec4<f32>(mix(c.rgb, rgb, a), c.a);
}
