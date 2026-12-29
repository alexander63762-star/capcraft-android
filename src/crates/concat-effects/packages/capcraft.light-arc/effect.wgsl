struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.5 * aspect, 1.05);
    let r = length(p - centre);
    let arc = exp(-abs(r - (0.62 + sin(t * 0.8) * 0.05)) / 0.03);
    let tint = mix(params.color.rgb, vec3<f32>(0.45, 0.85, 1.0), uv.x);
    return vec4<f32>(c.rgb + tint * arc * a * 0.75, c.a);
}
