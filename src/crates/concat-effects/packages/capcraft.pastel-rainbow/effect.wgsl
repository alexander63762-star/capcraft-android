struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let center = vec2<f32>(0.5 * aspect, 1.05);
    let d = length(p - center);
    let band = smoothstep(0.95, 0.9, d) * smoothstep(0.55, 0.62, d);
    let hue = fract((d - 0.55) * 2.2);
    let tint = 0.65 + 0.35 * cos(6.2831 * (hue + vec3<f32>(0.0, 0.33, 0.67)));
    return vec4<f32>(mix(c.rgb, tint, band * a * 0.45), c.a);
}
